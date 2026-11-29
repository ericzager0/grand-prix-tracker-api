package com.uade.grandprixtracker.shared.http;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.uade.grandprixtracker.booking.dto.ReservaResponseDto;
import com.uade.grandprixtracker.payment.dto.MetodoPagoResponseDto;
import com.uade.grandprixtracker.user.dto.UserProfileResponseDto;
import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.UUID;
import org.junit.jupiter.api.Test;

class ETagUtilTest {

    @Test
    void forUserProfile_EsDeterministicoYMutaSiCambiaUnCampo() {
        UUID id = UUID.randomUUID();
        UserProfileResponseDto p1 = new UserProfileResponseDto(id, "Franco", "Colapinto", "f@gp.test", "+54", BigDecimal.TEN, "#E10600");
        UserProfileResponseDto p2 = new UserProfileResponseDto(id, "Franco", "Colapinto", "f@gp.test", "+54", BigDecimal.TEN, "#E10600");
        UserProfileResponseDto pMod = new UserProfileResponseDto(id, "Franco", "Colapinto", "f@gp.test", "+54", BigDecimal.TEN, "#000000");

        String tag1 = ETagUtil.forUserProfile(p1);
        assertEquals(tag1, ETagUtil.forUserProfile(p2));
        assertTrue(tag1.matches("^\"[0-9a-f]{16}\"$"));
        assertNotEquals(tag1, ETagUtil.forUserProfile(pMod));
    }

    @Test
    void forPaymentMethods_OrdenaDeFormaDeterministicaYManejaListaVacia() {
        MetodoPagoResponseDto m1 = new MetodoPagoResponseDto(
                UUID.fromString("00000000-0000-0000-0000-000000000001"), "Credito", "4242", "12/28", false, "A");
        MetodoPagoResponseDto m2 = new MetodoPagoResponseDto(
                UUID.fromString("00000000-0000-0000-0000-000000000002"), "Debito", "1111", "10/27", false, "B");

        assertEquals(ETagUtil.forPaymentMethods(List.of(m1, m2)), ETagUtil.forPaymentMethods(List.of(m2, m1)));
        assertNotEquals(ETagUtil.forPaymentMethods(List.of()), ETagUtil.forPaymentMethods(List.of(m1)));
    }

    @Test
    void forBooking_CambiaCuandoCambiaEstado() {
        UUID id = UUID.randomUUID();
        ReservaResponseDto pagada = new ReservaResponseDto(
                id, "GP-12345678", "Pagada", OffsetDateTime.now(), new BigDecimal("500.00"),
                true, false, false, false, null, null, null, List.of(), List.of(), List.of());
        ReservaResponseDto cancelada = new ReservaResponseDto(
                id, "GP-12345678", "Cancelada", OffsetDateTime.now(), new BigDecimal("500.00"),
                true, false, false, false, null, null, null, List.of(), List.of(), List.of());

        assertNotEquals(ETagUtil.forBooking(pagada), ETagUtil.forBooking(cancelada));
    }

    @Test
    void matches_SoportaWildcardListaYRechazaWeakTagsYVacios() {
        String current = "\"0123456789abcdef\"";

        assertTrue(ETagUtil.matches("*", current));
        assertTrue(ETagUtil.matches(current, current));
        assertTrue(ETagUtil.matches("\"aaaaaaaaaaaaaaaa\", \"0123456789abcdef\"", current));
        assertFalse(ETagUtil.matches("W/\"0123456789abcdef\"", current));
        assertFalse(ETagUtil.matches("\"ffffffffffffffff\"", current));
        assertFalse(ETagUtil.matches(null, current));
        assertFalse(ETagUtil.matches("   ", current));
        assertFalse(ETagUtil.matches(current, null));
    }
}
