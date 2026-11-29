package com.uade.grandprixtracker.booking.service;

import com.uade.grandprixtracker.booking.dto.CheckoutRequestDto;
import com.uade.grandprixtracker.booking.dto.ReservaResponseDto;
import com.uade.grandprixtracker.shared.exception.IdempotencyConflictException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.time.Clock;
import java.time.Duration;
import java.time.Instant;
import java.util.HexFormat;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.UUID;
import java.util.function.Supplier;
import java.util.regex.Pattern;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import tools.jackson.databind.json.JsonMapper;

/**
 * Almacén acotado en memoria con TTL de 24h y aislamiento por cliente para soporte de Idempotency-Key
 * en POST /bookings (sin infraestructura externa).
 */
@Component
public class IdempotencyStore {

    static final int DEFAULT_MAX_ENTRIES = 1000;
    static final Duration DEFAULT_TTL = Duration.ofHours(24);
    private static final Pattern KEY_PATTERN = Pattern.compile("^[A-Za-z0-9._:-]{1,128}$");

    private final JsonMapper jsonMapper;
    private final Clock clock;
    private final Duration ttl;
    private final Map<String, CacheEntry> cache;

    @Autowired
    public IdempotencyStore(JsonMapper jsonMapper, ObjectProvider<Clock> clockProvider) {
        this(jsonMapper, clockProvider.getIfAvailable(Clock::systemUTC), DEFAULT_MAX_ENTRIES, DEFAULT_TTL);
    }

    public IdempotencyStore(JsonMapper jsonMapper, Clock clock) {
        this(jsonMapper, clock, DEFAULT_MAX_ENTRIES, DEFAULT_TTL);
    }

    IdempotencyStore(JsonMapper jsonMapper, Clock clock, int maxEntries, Duration ttl) {
        this.jsonMapper = jsonMapper;
        this.clock = clock;
        this.ttl = ttl;
        this.cache = new LinkedHashMap<>(Math.min(maxEntries, 128), 0.75f, true) {
            @Override
            protected boolean removeEldestEntry(Map.Entry<String, CacheEntry> eldest) {
                return size() > maxEntries;
            }
        };
    }

    public ReservaResponseDto execute(
            UUID idCliente,
            String idempotencyKey,
            CheckoutRequestDto request,
            Supplier<ReservaResponseDto> action) {
        validateKey(idempotencyKey);

        String compositeKey = idCliente + ":" + idempotencyKey;
        String fingerprint = computeFingerprint(idCliente, request);
        Instant now = clock.instant();

        synchronized (cache) {
            CacheEntry existing = cache.get(compositeKey);
            if (existing != null) {
                if (now.isBefore(existing.expiresAt())) {
                    if (existing.fingerprint().equals(fingerprint)) {
                        return existing.response();
                    }
                    throw new IdempotencyConflictException(
                            "La clave Idempotency-Key ya fue utilizada con un payload distinto");
                }
                cache.remove(compositeKey);
            }
        }

        ReservaResponseDto response = action.get();

        synchronized (cache) {
            Instant storedAt = clock.instant();
            cache.put(compositeKey, new CacheEntry(fingerprint, response, storedAt.plus(ttl)));
        }

        return response;
    }

    private static void validateKey(String idempotencyKey) {
        if (idempotencyKey == null || !KEY_PATTERN.matcher(idempotencyKey).matches()) {
            throw new IllegalArgumentException("Header Idempotency-Key inválido");
        }
    }

    private String computeFingerprint(UUID idCliente, CheckoutRequestDto request) {
        try {
            String serialized = idCliente + ":" + jsonMapper.writeValueAsString(request);
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] hash = digest.digest(serialized.getBytes(StandardCharsets.UTF_8));
            return HexFormat.of().formatHex(hash);
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException("Algoritmo SHA-256 no disponible", e);
        }
    }

    private record CacheEntry(String fingerprint, ReservaResponseDto response, Instant expiresAt) {}
}
