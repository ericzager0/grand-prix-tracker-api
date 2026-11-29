package com.uade.grandprixtracker.notification.email;

import io.github.resilience4j.circuitbreaker.CallNotPermittedException;
import io.github.resilience4j.circuitbreaker.CircuitBreaker;
import io.github.resilience4j.circuitbreaker.CircuitBreakerConfig;
import io.github.resilience4j.retry.Retry;
import io.github.resilience4j.retry.RetryConfig;
import java.time.Duration;
import java.util.List;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.http.client.SimpleClientHttpRequestFactory;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;

/**
 * Cliente HTTP de la API transaccional de Brevo (POST /v3/smtp/email).
 * Se usa la API HTTP y no SMTP porque Render bloquea los puertos SMTP en el plan free.
 */
@Component
public class BrevoEmailSender {

    private static final Logger log = LoggerFactory.getLogger(BrevoEmailSender.class);
    private static final String BREVO_API_URL = "https://api.brevo.com/v3/smtp/email";

    private final BrevoProperties properties;
    private final RestClient restClient;
    private final CircuitBreaker circuitBreaker;
    private final Retry retry;

    @Autowired
    public BrevoEmailSender(BrevoProperties properties) {
        this(properties, buildRestClient(properties), defaultCircuitBreaker(), defaultRetry());
    }

    public BrevoEmailSender(
            BrevoProperties properties,
            RestClient restClient,
            CircuitBreaker circuitBreaker,
            Retry retry) {
        this.properties = properties;
        this.restClient = restClient;
        this.circuitBreaker = circuitBreaker;
        this.retry = retry;
    }

    private static RestClient buildRestClient(BrevoProperties properties) {
        // Timeouts cortos (<= 5s): si Brevo no responde, no queremos hilos colgados.
        SimpleClientHttpRequestFactory requestFactory = new SimpleClientHttpRequestFactory();
        requestFactory.setConnectTimeout(Duration.ofSeconds(5));
        requestFactory.setReadTimeout(Duration.ofSeconds(5));

        return RestClient.builder()
                .baseUrl(BREVO_API_URL)
                .requestFactory(requestFactory)
                .defaultHeader("api-key", properties.apiKey() != null ? properties.apiKey() : "")
                .build();
    }

    static CircuitBreaker defaultCircuitBreaker() {
        CircuitBreakerConfig config = CircuitBreakerConfig.custom()
                .failureRateThreshold(50)
                .minimumNumberOfCalls(4)
                .waitDurationInOpenState(Duration.ofSeconds(30))
                .build();
        return CircuitBreaker.of("brevoEmailSender", config);
    }

    static Retry defaultRetry() {
        RetryConfig config = RetryConfig.custom()
                .maxAttempts(2)
                .waitDuration(Duration.ofMillis(200))
                .build();
        return Retry.of("brevoEmailSender", config);
    }

    public boolean isConfigured() {
        return properties.isConfigured();
    }

    /**
     * Envía un email HTML protegido por CircuitBreaker y Retry.
     * Si el circuito está abierto, degrada de forma segura sin lanzar excepción.
     */
    public void send(String toEmail, String toName, String subject, String htmlContent) {
        BrevoEmailRequest body = new BrevoEmailRequest(
                new Contact(properties.senderName(), properties.senderEmail()),
                List.of(new Contact(toName, toEmail)),
                subject,
                htmlContent
        );

        try {
            Runnable decorated = Retry.decorateRunnable(
                    retry,
                    CircuitBreaker.decorateRunnable(circuitBreaker, () -> restClient.post()
                            .contentType(MediaType.APPLICATION_JSON)
                            .accept(MediaType.APPLICATION_JSON)
                            .body(body)
                            .retrieve()
                            .toBodilessEntity()));
            decorated.run();
        } catch (CallNotPermittedException ex) {
            log.warn("Circuito de Brevo abierto: se omite el envío de email a {}", toEmail);
        }
    }

    public record Contact(String name, String email) {}

    public record BrevoEmailRequest(Contact sender, List<Contact> to, String subject, String htmlContent) {}
}
