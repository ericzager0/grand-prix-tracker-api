package com.uade.grandprixtracker.notification.email;

import static org.junit.jupiter.api.Assertions.assertDoesNotThrow;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.springframework.test.web.client.match.MockRestRequestMatchers.method;
import static org.springframework.test.web.client.match.MockRestRequestMatchers.requestTo;
import static org.springframework.test.web.client.response.MockRestResponseCreators.withStatus;
import static org.springframework.test.web.client.response.MockRestResponseCreators.withSuccess;

import io.github.resilience4j.circuitbreaker.CircuitBreaker;
import io.github.resilience4j.retry.Retry;
import org.junit.jupiter.api.Test;
import org.springframework.http.HttpMethod;
import org.springframework.http.HttpStatus;
import org.springframework.test.web.client.MockRestServiceServer;
import org.springframework.web.client.RestClient;

class BrevoEmailSenderTest {

    private static final String URL = "https://api.brevo.com/v3/smtp/email";

    @Test
    void send_FalloTransitorio_ReintentaYCompletaConExito() {
        BrevoProperties props = new BrevoProperties("api-key", "noreply@gp.test", "GP Tracker");
        RestClient.Builder builder = RestClient.builder().baseUrl(URL);
        MockRestServiceServer server = MockRestServiceServer.bindTo(builder).build();

        server.expect(requestTo(URL))
                .andExpect(method(HttpMethod.POST))
                .andRespond(withStatus(HttpStatus.SERVICE_UNAVAILABLE));
        server.expect(requestTo(URL))
                .andExpect(method(HttpMethod.POST))
                .andRespond(withSuccess());

        BrevoEmailSender sender = new BrevoEmailSender(
                props, builder.build(), BrevoEmailSender.defaultCircuitBreaker(), BrevoEmailSender.defaultRetry());

        assertTrue(sender.isConfigured());
        assertDoesNotThrow(() -> sender.send("user@gp.test", "Franco", "Confirmación", "<p>OK</p>"));
        server.verify();
    }

    @Test
    void send_CircuitoAbierto_DegradaSinLanzarExcepcionNiLlamarRed() {
        BrevoProperties props = new BrevoProperties("api-key", "noreply@gp.test", "GP Tracker");
        RestClient.Builder builder = RestClient.builder().baseUrl(URL);
        MockRestServiceServer server = MockRestServiceServer.bindTo(builder).build();

        CircuitBreaker cb = BrevoEmailSender.defaultCircuitBreaker();
        cb.transitionToOpenState();
        Retry retry = BrevoEmailSender.defaultRetry();

        BrevoEmailSender sender = new BrevoEmailSender(props, builder.build(), cb, retry);

        assertDoesNotThrow(() -> sender.send("user@gp.test", "Franco", "Confirmación", "<p>OK</p>"));
        server.verify();
    }
}
