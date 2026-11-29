package com.uade.grandprixtracker.shared.http;

import com.uade.grandprixtracker.booking.dto.ReservaResponseDto;
import com.uade.grandprixtracker.payment.dto.MetodoPagoResponseDto;
import com.uade.grandprixtracker.user.dto.UserProfileResponseDto;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Comparator;
import java.util.HexFormat;
import java.util.List;
import java.util.Objects;
import java.util.stream.Collectors;

/**
 * Genera ETags fuertes determinísticos (SHA-256 truncado a 16 caracteres hexadecimales)
 * y valida headers If-Match según RFC 9110 §13.1.1 sin alterar el esquema SQL.
 */
public final class ETagUtil {

    private ETagUtil() {
    }

    public static String forUserProfile(UserProfileResponseDto dto) {
        String raw = join(
                dto.idCliente(),
                dto.nombre(),
                dto.apellido(),
                dto.telefono(),
                dto.dni(),
                dto.color());
        return strongTag(raw);
    }

    public static String forPaymentMethod(MetodoPagoResponseDto dto) {
        String raw = join(
                dto.idMetodoPago(),
                dto.tipo(),
                dto.ultimos4Digitos(),
                dto.fechaExpiracion(),
                dto.nombre_titular());
        return strongTag(raw);
    }

    public static String forPaymentMethods(List<MetodoPagoResponseDto> dtos) {
        if (dtos == null || dtos.isEmpty()) {
            return strongTag("empty");
        }
        String raw = dtos.stream()
                .sorted(Comparator.comparing(d -> Objects.toString(d.idMetodoPago(), "")))
                .map(ETagUtil::forPaymentMethod)
                .collect(Collectors.joining(","));
        return strongTag(raw);
    }

    public static String forBooking(ReservaResponseDto dto) {
        String raw = join(
                dto.idReserva(),
                dto.codigoConfirmacion(),
                dto.estado(),
                dto.totalUsd());
        return strongTag(raw);
    }

    /**
     * Evalúa coincidencia fuerte de If-Match (RFC 9110 §13.1.1).
     * Acepta "*" o una lista separada por comas de entity-tags fuertes. Rechaza weak tags (W/).
     */
    public static boolean matches(String ifMatchHeader, String currentEtag) {
        if (ifMatchHeader == null || ifMatchHeader.isBlank() || currentEtag == null || currentEtag.isBlank()) {
            return false;
        }
        String trimmed = ifMatchHeader.trim();
        if ("*".equals(trimmed)) {
            return true;
        }
        String[] candidates = trimmed.split(",");
        for (String candidate : candidates) {
            String tag = candidate.trim();
            if (tag.startsWith("W/") || tag.startsWith("w/")) {
                continue;
            }
            if (tag.equals(currentEtag)) {
                return true;
            }
        }
        return false;
    }

    private static String join(Object... values) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < values.length; i++) {
            if (i > 0) {
                sb.append('|');
            }
            sb.append(values[i] != null ? values[i].toString() : "");
        }
        return sb.toString();
    }

    private static String strongTag(String content) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] hash = digest.digest(content.getBytes(StandardCharsets.UTF_8));
            String hex = HexFormat.of().formatHex(hash).substring(0, 16);
            return "\"" + hex + "\"";
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException("Algoritmo SHA-256 no disponible", e);
        }
    }
}
