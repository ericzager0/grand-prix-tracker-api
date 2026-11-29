package com.uade.grandprixtracker.auth.filter;

import com.uade.grandprixtracker.shared.exception.ProblemDetailFactory;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.Clock;
import java.time.Duration;
import java.time.Instant;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ProblemDetail;
import org.springframework.web.filter.OncePerRequestFilter;
import tools.jackson.databind.json.JsonMapper;

/**
 * Filtro de Rate Limiting acotado en memoria por dirección IP (sin Redis).
 * Responde HTTP 429 Too Many Requests con Retry-After y application/problem+json (RFC 9457).
 */
public class RateLimitFilter extends OncePerRequestFilter {

    static final int MAX_CLIENTS = 10_000;

    private final boolean enabled;
    private final int maxRequests;
    private final Duration window;
    private final Clock clock;
    private final JsonMapper jsonMapper;
    private final ConcurrentHashMap<String, ClientWindow> buckets = new ConcurrentHashMap<>();

    public RateLimitFilter(boolean enabled, int maxRequests, long windowSeconds, Clock clock, JsonMapper jsonMapper) {
        this.enabled = enabled;
        this.maxRequests = Math.max(1, maxRequests);
        this.window = Duration.ofSeconds(Math.max(1, windowSeconds));
        this.clock = clock;
        this.jsonMapper = jsonMapper;
    }

    @Override
    protected void doFilterInternal(
            HttpServletRequest request,
            HttpServletResponse response,
            FilterChain filterChain) throws ServletException, IOException {
        if (!enabled || HttpMethod.OPTIONS.matches(request.getMethod())) {
            filterChain.doFilter(request, response);
            return;
        }

        String clientKey = resolveClientIp(request);
        Instant now = clock.instant();

        if (buckets.size() >= MAX_CLIENTS && !buckets.containsKey(clientKey)) {
            evictExpiredOrOldest(now);
        }

        ClientWindow bucket = buckets.compute(clientKey, (key, existing) -> {
            if (existing == null || !now.isBefore(existing.windowStart.plus(window))) {
                return new ClientWindow(now, new AtomicInteger(1));
            }
            existing.count.incrementAndGet();
            return existing;
        });

        if (bucket.count.get() > maxRequests) {
            long retryAfter = Math.max(1L, Duration.between(now, bucket.windowStart.plus(window)).toSeconds());
            response.setStatus(HttpStatus.TOO_MANY_REQUESTS.value());
            response.setHeader(HttpHeaders.RETRY_AFTER, String.valueOf(retryAfter));
            response.setContentType(MediaType.APPLICATION_PROBLEM_JSON_VALUE);
            response.setCharacterEncoding("UTF-8");
            ProblemDetail problem = ProblemDetailFactory.build(
                    HttpStatus.TOO_MANY_REQUESTS,
                    "Demasiadas solicitudes",
                    "Límite de solicitudes excedido. Intentá de nuevo en unos segundos.",
                    "rate-limit-exceeded");
            jsonMapper.writeValue(response.getOutputStream(), ProblemDetailFactory.toFlatMap(problem));
            return;
        }

        filterChain.doFilter(request, response);
    }

    private void evictExpiredOrOldest(Instant now) {
        Iterator<Map.Entry<String, ClientWindow>> iterator = buckets.entrySet().iterator();
        while (iterator.hasNext()) {
            Map.Entry<String, ClientWindow> entry = iterator.next();
            if (!now.isBefore(entry.getValue().windowStart.plus(window))) {
                iterator.remove();
            }
        }
        if (buckets.size() >= MAX_CLIENTS) {
            Iterator<String> keyIter = buckets.keySet().iterator();
            if (keyIter.hasNext()) {
                buckets.remove(keyIter.next());
            }
        }
    }

    static String resolveClientIp(HttpServletRequest request) {
        String forwarded = request.getHeader("X-Forwarded-For");
        if (forwarded != null && !forwarded.isBlank()) {
            int comma = forwarded.indexOf(',');
            String first = (comma >= 0 ? forwarded.substring(0, comma) : forwarded).trim();
            if (!first.isBlank()) {
                return first;
            }
        }
        String remoteAddr = request.getRemoteAddr();
        return remoteAddr != null && !remoteAddr.isBlank() ? remoteAddr : "unknown";
    }

    private static final class ClientWindow {
        final Instant windowStart;
        final AtomicInteger count;

        ClientWindow(Instant windowStart, AtomicInteger count) {
            this.windowStart = windowStart;
            this.count = count;
        }
    }
}
