package com.uade.grandprixtracker.booking.service;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.junit.jupiter.api.Assertions.assertThrows;

import com.uade.grandprixtracker.booking.dto.CheckoutRequestDto;
import com.uade.grandprixtracker.booking.dto.CheckoutRequestDto.EntradaItem;
import com.uade.grandprixtracker.booking.dto.ReservaResponseDto;
import com.uade.grandprixtracker.payment.dto.PagoRequestDto;
import com.uade.grandprixtracker.shared.exception.IdempotencyConflictException;
import java.math.BigDecimal;
import java.time.Clock;
import java.time.Duration;
import java.time.Instant;
import java.time.OffsetDateTime;
import java.time.ZoneId;
import java.time.ZoneOffset;
import java.util.List;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicReference;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import tools.jackson.databind.json.JsonMapper;

class IdempotencyStoreTest {

    private JsonMapper jsonMapper;
    private MutableClock clock;
    private IdempotencyStore store;

    @BeforeEach
    void setUp() {
        jsonMapper = JsonMapper.builder().build();
        clock = new MutableClock(Instant.parse("2026-10-01T12:00:00Z"));
        store = new IdempotencyStore(jsonMapper, clock, 3, Duration.ofHours(24));
    }

    private CheckoutRequestDto request(UUID idEvento, int cantidad) {
        return new CheckoutRequestDto(
                idEvento,
                List.of(new EntradaItem(UUID.fromString("11111111-1111-4111-8111-111111111111"), cantidad)),
                List.of(),
                List.of(),
                new PagoRequestDto(UUID.fromString("22222222-2222-4222-8222-222222222222"), null, null, null, null));
    }

    private ReservaResponseDto reserva(String codigo) {
        return new ReservaResponseDto(
                UUID.randomUUID(), codigo, "Pagada", OffsetDateTime.parse("2026-10-01T12:00:00Z"),
                new BigDecimal("350.00"), true, false, false, false,
                UUID.randomUUID(), null, null, List.of(), List.of(), List.of());
    }

    @Test
    void mismoClienteYPayload_DevuelveCacheSinEjecutarAccionDosVeces() {
        UUID idCliente = UUID.randomUUID();
        CheckoutRequestDto req = request(UUID.randomUUID(), 2);
        ReservaResponseDto esperada = reserva("GP-IDEMP001");
        AtomicInteger invocaciones = new AtomicInteger();

        ReservaResponseDto r1 = store.execute(idCliente, "key-1", req, () -> {
            invocaciones.incrementAndGet();
            return esperada;
        });
        ReservaResponseDto r2 = store.execute(idCliente, "key-1", req, () -> {
            invocaciones.incrementAndGet();
            return reserva("GP-OTRA0001");
        });

        assertSame(esperada, r1);
        assertSame(esperada, r2);
        assertEquals(1, invocaciones.get());
    }

    @Test
    void mismaClaveConDistintoPayload_LanzaIdempotencyConflictException() {
        UUID idCliente = UUID.randomUUID();
        UUID idEvento = UUID.randomUUID();
        store.execute(idCliente, "key-conflict", request(idEvento, 1), () -> reserva("GP-CONF0001"));

        assertThrows(IdempotencyConflictException.class, () ->
                store.execute(idCliente, "key-conflict", request(idEvento, 3), () -> reserva("GP-CONF0002")));
    }

    @Test
    void formatoDeClaveInvalido_LanzaIllegalArgumentException() {
        UUID idCliente = UUID.randomUUID();
        CheckoutRequestDto req = request(UUID.randomUUID(), 1);

        assertThrows(IllegalArgumentException.class, () -> store.execute(idCliente, "", req, () -> reserva("GP-1")));
        assertThrows(IllegalArgumentException.class, () -> store.execute(idCliente, "clave con espacios", req, () -> reserva("GP-1")));
        assertThrows(IllegalArgumentException.class, () -> store.execute(idCliente, "a".repeat(129), req, () -> reserva("GP-1")));
    }

    @Test
    void claveExpiradaPorTtl_VuelveAEjecutarAccion() {
        UUID idCliente = UUID.randomUUID();
        CheckoutRequestDto req = request(UUID.randomUUID(), 1);
        AtomicInteger invocaciones = new AtomicInteger();

        store.execute(idCliente, "key-ttl", req, () -> {
            invocaciones.incrementAndGet();
            return reserva("GP-TTL00001");
        });

        clock.advance(Duration.ofHours(25));

        ReservaResponseDto r2 = store.execute(idCliente, "key-ttl", req, () -> {
            invocaciones.incrementAndGet();
            return reserva("GP-TTL00002");
        });

        assertEquals("GP-TTL00002", r2.codigoConfirmacion());
        assertEquals(2, invocaciones.get());
    }

    @Test
    void eviccionPorTopeMaximo_DescartaEntradaMasAntigua() {
        UUID idCliente = UUID.randomUUID();
        UUID idEvento = UUID.randomUUID();
        CheckoutRequestDto req = request(idEvento, 1);

        store.execute(idCliente, "k1", req, () -> reserva("GP-1"));
        store.execute(idCliente, "k2", req, () -> reserva("GP-2"));
        store.execute(idCliente, "k3", req, () -> reserva("GP-3"));
        store.execute(idCliente, "k4", req, () -> reserva("GP-4"));

        // k1 fue evictada por maxEntries=3
        AtomicInteger invocaciones = new AtomicInteger();
        ReservaResponseDto nueva = store.execute(idCliente, "k1", req, () -> {
            invocaciones.incrementAndGet();
            return reserva("GP-1-NEW");
        });

        assertEquals(1, invocaciones.get());
        assertEquals("GP-1-NEW", nueva.codigoConfirmacion());
    }

    @Test
    void aislamientoEntreClientes_MismaClaveNoColisionaEntreUsuarios() {
        UUID clienteA = UUID.randomUUID();
        UUID clienteB = UUID.randomUUID();
        UUID idEvento = UUID.randomUUID();

        ReservaResponseDto resA = store.execute(clienteA, "shared-key", request(idEvento, 1), () -> reserva("GP-A"));
        ReservaResponseDto resB = store.execute(clienteB, "shared-key", request(idEvento, 2), () -> reserva("GP-B"));

        assertEquals("GP-A", resA.codigoConfirmacion());
        assertEquals("GP-B", resB.codigoConfirmacion());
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
