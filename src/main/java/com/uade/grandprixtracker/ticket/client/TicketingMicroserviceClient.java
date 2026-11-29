package com.uade.grandprixtracker.ticket.client;

import com.uade.grandprixtracker.shared.exception.ResourceNotFoundException;
import com.uade.grandprixtracker.shared.exception.ServicioExternoException;
import com.uade.grandprixtracker.shared.exception.StockInsuficienteException;
import io.github.resilience4j.circuitbreaker.CallNotPermittedException;
import io.github.resilience4j.circuitbreaker.CircuitBreaker;
import io.github.resilience4j.circuitbreaker.CircuitBreakerConfig;
import io.github.resilience4j.retry.Retry;
import io.github.resilience4j.retry.RetryConfig;
import java.io.InputStream;
import java.time.Duration;
import java.util.UUID;
import java.util.function.Supplier;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.ParameterizedTypeReference;
import org.springframework.http.HttpStatus;
import org.springframework.http.HttpStatusCode;
import org.springframework.http.MediaType;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.stereotype.Component;
import org.springframework.web.client.ResourceAccessException;
import org.springframework.web.client.RestClient;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.json.JsonMapper;

/**
 * Cliente HTTP para interactuar con el microservicio de Ticketing de F1.
 * Valida la disponibilidad de entradas, descuenta el stock y permite liberar/compensar en el sistema SOAP legado.
 */
@Component
public class TicketingMicroserviceClient {

    private static final Logger log = LoggerFactory.getLogger(TicketingMicroserviceClient.class);

    private final RestClient restClient;
    private final String endpointUrl;
    private final String liberarEndpointUrl;
    private final String apiKey;
    private final JsonMapper jsonMapper;
    private final CircuitBreaker circuitBreaker;
    private final Retry retry;

    @Autowired
    public TicketingMicroserviceClient(
            @Value("${ticketing.microservice.url:https://microservice-ticketing-gp.onrender.com/api/microservicios/tickets/reservar}")
            String endpointUrl,
            @Value("${ticketing.microservice.liberar-url:}")
            String liberarUrl,
            @Value("${ticketing.microservice.api-key:}")
            String apiKey,
            @Value("${ticketing.microservice.connect-timeout-seconds:4}")
            int connectTimeoutSeconds,
            @Value("${ticketing.microservice.read-timeout-seconds:5}")
            int readTimeoutSeconds,
            JsonMapper jsonMapper) {
        this(buildRestClient(connectTimeoutSeconds, readTimeoutSeconds),
                endpointUrl,
                liberarUrl,
                apiKey,
                jsonMapper,
                defaultCircuitBreaker(),
                defaultRetry());
    }

    public TicketingMicroserviceClient(
            RestClient restClient,
            String endpointUrl,
            JsonMapper jsonMapper) {
        this(restClient, endpointUrl, "", "", jsonMapper, defaultCircuitBreaker(), defaultRetry());
    }

    public TicketingMicroserviceClient(
            RestClient restClient,
            String endpointUrl,
            String liberarUrl,
            String apiKey,
            JsonMapper jsonMapper,
            CircuitBreaker circuitBreaker,
            Retry retry) {
        this.restClient = restClient;
        this.endpointUrl = endpointUrl;
        this.liberarEndpointUrl = resolveLiberarUrl(endpointUrl, liberarUrl);
        this.apiKey = apiKey;
        this.jsonMapper = jsonMapper;
        this.circuitBreaker = circuitBreaker;
        this.retry = retry;
    }

    static CircuitBreaker defaultCircuitBreaker() {
        CircuitBreakerConfig config = CircuitBreakerConfig.custom()
                .failureRateThreshold(50)
                .minimumNumberOfCalls(4)
                .slidingWindowSize(10)
                .waitDurationInOpenState(Duration.ofSeconds(15))
                .permittedNumberOfCallsInHalfOpenState(2)
                .ignoreExceptions(
                        StockInsuficienteException.class,
                        ResourceNotFoundException.class,
                        IllegalArgumentException.class)
                .build();
        return CircuitBreaker.of("ticketingMicroservice", config);
    }

    static Retry defaultRetry() {
        RetryConfig config = RetryConfig.custom()
                .maxAttempts(2)
                .waitDuration(Duration.ofMillis(200))
                .retryExceptions(ServicioExternoException.class)
                .ignoreExceptions(
                        StockInsuficienteException.class,
                        ResourceNotFoundException.class,
                        IllegalArgumentException.class)
                .build();
        return Retry.of("ticketingMicroservice", config);
    }

    static String resolveLiberarUrl(String endpointUrl, String liberarUrl) {
        if (liberarUrl != null && !liberarUrl.isBlank()) {
            return liberarUrl.trim();
        }
        if (endpointUrl == null || endpointUrl.isBlank()) {
            return "/liberar";
        }
        int lastReservar = endpointUrl.lastIndexOf("/reservar");
        if (lastReservar >= 0) {
            return endpointUrl.substring(0, lastReservar)
                    + "/liberar"
                    + endpointUrl.substring(lastReservar + "/reservar".length());
        }
        return endpointUrl.endsWith("/") ? endpointUrl + "liberar" : endpointUrl + "/liberar";
    }

    private static RestClient buildRestClient(int connectTimeoutSeconds, int readTimeoutSeconds) {
        SimpleClientHttpRequestFactory requestFactory = new SimpleClientHttpRequestFactory();
        requestFactory.setConnectTimeout(Duration.ofSeconds(connectTimeoutSeconds));
        requestFactory.setReadTimeout(Duration.ofSeconds(readTimeoutSeconds));

        return RestClient.builder()
                .requestFactory(requestFactory)
                .build();
    }

    /**
     * Realiza la reserva de entradas en el microservicio externo.
     * En caso de stock insuficiente en el sistema SOAP legado, el microservicio devuelve HTTP 409
     * y este método lanza {@link StockInsuficienteException} con el mensaje detallado.
     *
     * @param idEntrada Identificador UUID de la entrada en Supabase
     * @param cantidad  Cantidad de entradas a reservar
     * @return Respuesta de confirmación emitida por el sistema legado SOAP
     */
    public TicketingMicroserviceResponse reservar(UUID idEntrada, int cantidad) {
        log.info("Llamando al microservicio de ticketing para reservar: idEntrada={}, cantidad={}", idEntrada, cantidad);
        try {
            Supplier<TicketingMicroserviceResponse> decorated = Retry.decorateSupplier(
                    retry,
                    CircuitBreaker.decorateSupplier(circuitBreaker, () -> ejecutarReserva(idEntrada, cantidad)));
            return decorated.get();
        } catch (CallNotPermittedException ex) {
            log.warn("Circuito abierto para microservicio de ticketing al reservar entrada {}", idEntrada);
            throw new ServicioExternoException(
                    "Circuito abierto: el microservicio de tickets no está disponible temporalmente", ex);
        }
    }

    /**
     * Compensa una reserva previa en el sistema SOAP legado liberando el stock descontado.
     *
     * @param idEntrada      Identificador UUID de la entrada
     * @param cantidad       Cantidad de entradas a liberar
     * @param idempotencyKey Clave determinística de idempotencia para evitar liberaciones duplicadas
     */
    public void liberar(UUID idEntrada, int cantidad, String idempotencyKey) {
        log.info("Compensando stock en microservicio de ticketing: idEntrada={}, cantidad={}, idempotencyKey={}",
                idEntrada, cantidad, idempotencyKey);
        try {
            Runnable decorated = Retry.decorateRunnable(
                    retry,
                    CircuitBreaker.decorateRunnable(circuitBreaker,
                            () -> ejecutarLiberacion(idEntrada, cantidad, idempotencyKey)));
            decorated.run();
        } catch (CallNotPermittedException ex) {
            log.warn("Circuito abierto para microservicio de ticketing al liberar entrada {}", idEntrada);
            throw new ServicioExternoException(
                    "Circuito abierto: el microservicio de tickets no está disponible temporalmente", ex);
        }
    }

    private TicketingMicroserviceResponse ejecutarReserva(UUID idEntrada, int cantidad) {
        TicketingMicroserviceRequest request = new TicketingMicroserviceRequest(idEntrada, cantidad);

        try {
            RestClient.RequestBodySpec spec = restClient.post()
                    .uri(endpointUrl)
                    .contentType(MediaType.APPLICATION_JSON)
                    .accept(MediaType.APPLICATION_JSON);
            applyOptionalApiKey(spec);

            TicketingApiResponse<TicketingMicroserviceResponse> response = spec
                    .body(request)
                    .retrieve()
                    .onStatus(HttpStatusCode::isError, (clientReq, clientResp) -> {
                        HttpStatusCode status = clientResp.getStatusCode();
                        String errorMessage = extractErrorMessage(clientResp.getBody());
                        log.warn("El microservicio de ticketing respondió con error {}: {}", status.value(), errorMessage);

                        if (status.value() == HttpStatus.CONFLICT.value()) {
                            throw new StockInsuficienteException(
                                    errorMessage != null && !errorMessage.isBlank()
                                            ? errorMessage
                                            : "Stock insuficiente para realizar la reserva");
                        }
                        if (status.value() == HttpStatus.NOT_FOUND.value()) {
                            throw new ResourceNotFoundException("Entrada", "id", idEntrada);
                        }
                        if (status.value() == HttpStatus.BAD_REQUEST.value()) {
                            throw new IllegalArgumentException(
                                    errorMessage != null && !errorMessage.isBlank()
                                            ? errorMessage
                                            : "Parámetros de reserva inválidos");
                        }
                        throw new ServicioExternoException(
                                "Error en el microservicio de tickets (" + status.value() + "): " + errorMessage);
                    })
                    .body(new ParameterizedTypeReference<TicketingApiResponse<TicketingMicroserviceResponse>>() {});

            if (response != null && response.data() != null) {
                log.info("Reserva confirmada en SOAP con código: {}", response.data().codigoConfirmacion());
                return response.data();
            }

            throw new ServicioExternoException("El microservicio de ticketing no devolvió información de la reserva.");
        } catch (ResourceAccessException ex) {
            log.error("Fallo de conexión con el microservicio de tickets: {}", ex.getMessage());
            throw new ServicioExternoException("No se pudo conectar con el microservicio de tickets: " + ex.getMessage(), ex);
        }
    }

    private void ejecutarLiberacion(UUID idEntrada, int cantidad, String idempotencyKey) {
        TicketingMicroserviceRequest request = new TicketingMicroserviceRequest(idEntrada, cantidad);

        try {
            RestClient.RequestBodySpec spec = restClient.post()
                    .uri(liberarEndpointUrl)
                    .contentType(MediaType.APPLICATION_JSON)
                    .accept(MediaType.APPLICATION_JSON);
            applyOptionalApiKey(spec);
            if (idempotencyKey != null && !idempotencyKey.isBlank()) {
                spec.header("Idempotency-Key", idempotencyKey);
            }

            spec.body(request)
                    .retrieve()
                    .onStatus(HttpStatusCode::isError, (clientReq, clientResp) -> {
                        HttpStatusCode status = clientResp.getStatusCode();
                        String errorMessage = extractErrorMessage(clientResp.getBody());
                        log.warn("Error al liberar stock en microservicio de ticketing ({}): {}",
                                status.value(), errorMessage);
                        throw new ServicioExternoException(
                                "Error al liberar stock en el microservicio de tickets (" + status.value() + "): " + errorMessage);
                    })
                    .toBodilessEntity();
        } catch (ResourceAccessException ex) {
            log.error("Fallo de conexión al liberar stock en microservicio de tickets: {}", ex.getMessage());
            throw new ServicioExternoException(
                    "No se pudo conectar con el microservicio de tickets para liberar stock: " + ex.getMessage(), ex);
        }
    }

    private void applyOptionalApiKey(RestClient.RequestBodySpec spec) {
        if (apiKey != null && !apiKey.isBlank()) {
            spec.header("X-API-Key", apiKey);
        }
    }

    private String extractErrorMessage(InputStream bodyStream) {
        if (bodyStream == null) {
            return null;
        }
        try {
            JsonNode root = jsonMapper.readTree(bodyStream);
            if (root.has("message") && !root.get("message").isNull()) {
                return root.get("message").asText();
            }
            if (root.has("detail") && !root.get("detail").isNull()) {
                return root.get("detail").asText();
            }
        } catch (Exception e) {
            log.debug("No se pudo parsear el cuerpo del error como JSON: {}", e.getMessage());
        }
        return null;
    }
}
