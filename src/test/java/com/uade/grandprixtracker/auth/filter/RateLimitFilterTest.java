package com.uade.grandprixtracker.auth.filter;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;

import jakarta.servlet.FilterChain;
import java.time.Clock;
import java.time.Duration;
import java.time.Instant;
import java.time.ZoneId;
import java.time.ZoneOffset;
import java.util.concurrent.atomic.AtomicReference;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.mock.web.MockHttpServletRequest;
import org.springframework.mock.web.MockHttpServletResponse;
import tools.jackson.databind.json.JsonMapper;

class RateLimitFilterTest {

    private MutableClock clock;
    private JsonMapper jsonMapper;

    @BeforeEach
    void setUp() {
        clock = new MutableClock(Instant.parse("2026-10-01T12:00:00Z"));
        jsonMapper = JsonMapper.builder().build();
    }

    @Test
    void debajoDelLimitePasaYAlSuperarloDevuelve429ConRetryAfterYProblemJson() throws Exception {
        RateLimitFilter filter = new RateLimitFilter(true, 2, 60, clock, jsonMapper);
        FilterChain chain = mock(FilterChain.class);

        for (int i = 0; i < 2; i++) {
            MockHttpServletRequest req = new MockHttpServletRequest("GET", "/events");
            req.addHeader("X-Forwarded-For", "203.0.113.10, 10.0.0.1");
            MockHttpServletResponse res = new MockHttpServletResponse();
            filter.doFilter(req, res, chain);
            assertEquals(200, res.getStatus());
        }
        verify(chain, times(2)).doFilter(org.mockito.ArgumentMatchers.any(), org.mockito.ArgumentMatchers.any());

        // Tercera request dentro de la misma ventana -> 429
        MockHttpServletRequest blockedReq = new MockHttpServletRequest("GET", "/events");
        blockedReq.addHeader("X-Forwarded-For", "203.0.113.10");
        MockHttpServletResponse blockedRes = new MockHttpServletResponse();
        filter.doFilter(blockedReq, blockedRes, chain);

        assertEquals(429, blockedRes.getStatus());
        assertNotNull(blockedRes.getHeader(HttpHeaders.RETRY_AFTER));
        assertTrue(Integer.parseInt(blockedRes.getHeader(HttpHeaders.RETRY_AFTER)) >= 1);
        assertTrue(blockedRes.getContentType().startsWith(MediaType.APPLICATION_PROBLEM_JSON_VALUE));
        assertTrue(blockedRes.getContentAsString().contains("\"status\":429"));
        assertTrue(blockedRes.getContentAsString().contains("\"success\":false"));
        verify(chain, times(2)).doFilter(org.mockito.ArgumentMatchers.any(), org.mockito.ArgumentMatchers.any());

        // Al avanzar más allá de la ventana, vuelve a permitir requests
        clock.advance(Duration.ofSeconds(61));
        MockHttpServletRequest afterWindowReq = new MockHttpServletRequest("GET", "/events");
        afterWindowReq.addHeader("X-Forwarded-For", "203.0.113.10");
        MockHttpServletResponse afterWindowRes = new MockHttpServletResponse();
        filter.doFilter(afterWindowReq, afterWindowRes, chain);

        assertEquals(200, afterWindowRes.getStatus());
        verify(chain, times(3)).doFilter(org.mockito.ArgumentMatchers.any(), org.mockito.ArgumentMatchers.any());
    }

    @Test
    void deshabilitadoOConOptions_DejaPasarSinContar() throws Exception {
        RateLimitFilter disabledFilter = new RateLimitFilter(false, 1, 60, clock, jsonMapper);
        FilterChain chain = mock(FilterChain.class);

        for (int i = 0; i < 3; i++) {
            disabledFilter.doFilter(new MockHttpServletRequest("GET", "/events"), new MockHttpServletResponse(), chain);
        }
        verify(chain, times(3)).doFilter(org.mockito.ArgumentMatchers.any(), org.mockito.ArgumentMatchers.any());

        RateLimitFilter enabledFilter = new RateLimitFilter(true, 1, 60, clock, jsonMapper);
        FilterChain optionsChain = mock(FilterChain.class);
        for (int i = 0; i < 3; i++) {
            enabledFilter.doFilter(new MockHttpServletRequest("OPTIONS", "/bookings"), new MockHttpServletResponse(), optionsChain);
        }
        verify(optionsChain, times(3)).doFilter(org.mockito.ArgumentMatchers.any(), org.mockito.ArgumentMatchers.any());
    }

    private static final class MutableClock extends Clock {
        private final AtomicReference<Instant> current;

        MutableClock(Instant initial) {
            this.current = new AtomicReference<>(initial);
        }

        void advance(Duration duration) {
            current.set(current.get().plus(duration));
        }

        @Override
        public ZoneId getZone() {
            return ZoneOffset.UTC;
        }

        @Override
        public Clock withZone(ZoneId zone) {
            return this;
        }

        @Override
        public Instant instant() {
            return current.get();
        }
    }
}
