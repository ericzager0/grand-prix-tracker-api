package com.uade.grandprixtracker.booking.controller;

import com.uade.grandprixtracker.booking.dto.CheckoutRequestDto;
import com.uade.grandprixtracker.booking.dto.ReservaResponseDto;
import com.uade.grandprixtracker.booking.service.CheckoutFacade;
import com.uade.grandprixtracker.booking.service.IdempotencyStore;
import com.uade.grandprixtracker.booking.service.ReservaService;
import com.uade.grandprixtracker.shared.exception.PreconditionFailedException;
import com.uade.grandprixtracker.shared.http.ETagUtil;
import com.uade.grandprixtracker.shared.response.ApiResponse;
import jakarta.validation.Valid;
import java.time.Clock;
import java.util.List;
import java.util.UUID;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import tools.jackson.databind.json.JsonMapper;

@RestController
@RequestMapping("/bookings")
public class BookingController {

    private final CheckoutFacade checkoutFacade;
    private final ReservaService reservaService;
    private final IdempotencyStore idempotencyStore;

    @Autowired
    public BookingController(
            CheckoutFacade checkoutFacade,
            ReservaService reservaService,
            ObjectProvider<IdempotencyStore> idempotencyStoreProvider) {
        this.checkoutFacade = checkoutFacade;
        this.reservaService = reservaService;
        this.idempotencyStore = idempotencyStoreProvider.getIfAvailable(
                () -> new IdempotencyStore(JsonMapper.builder().build(), Clock.systemUTC()));
    }

    public BookingController(CheckoutFacade checkoutFacade, ReservaService reservaService) {
        this.checkoutFacade = checkoutFacade;
        this.reservaService = reservaService;
        this.idempotencyStore = new IdempotencyStore(JsonMapper.builder().build(), Clock.systemUTC());
    }

    @PostMapping
    public ResponseEntity<ApiResponse<ReservaResponseDto>> checkout(
            @AuthenticationPrincipal Jwt jwt,
            @RequestHeader(value = "Idempotency-Key", required = false) String idempotencyKey,
            @Valid @RequestBody CheckoutRequestDto request) {
        UUID idCliente = idCliente(jwt);
        ReservaResponseDto reserva = idempotencyKey != null
                ? idempotencyStore.execute(idCliente, idempotencyKey, request,
                        () -> checkoutFacade.checkout(idCliente, request))
                : checkoutFacade.checkout(idCliente, request);
        return ResponseEntity.status(HttpStatus.CREATED)
                .eTag(ETagUtil.forBooking(reserva))
                .body(ApiResponse.success("Reserva confirmada", reserva));
    }

    @GetMapping
    public ResponseEntity<ApiResponse<List<ReservaResponseDto>>> getBookings(
            @AuthenticationPrincipal Jwt jwt) {
        List<ReservaResponseDto> reservas = reservaService.listarPorCliente(idCliente(jwt));
        return ResponseEntity.ok(ApiResponse.success("Reservas obtenidas correctamente", reservas));
    }

    @GetMapping("/{idReserva}")
    public ResponseEntity<ApiResponse<ReservaResponseDto>> getBooking(
            @AuthenticationPrincipal Jwt jwt,
            @PathVariable UUID idReserva) {
        ReservaResponseDto reserva = reservaService.obtener(idCliente(jwt), idReserva);
        return ResponseEntity.ok()
                .eTag(ETagUtil.forBooking(reserva))
                .body(ApiResponse.success("Reserva obtenida correctamente", reserva));
    }

    @PatchMapping("/{idReserva}/cancel")
    public ResponseEntity<ApiResponse<ReservaResponseDto>> cancelBooking(
            @AuthenticationPrincipal Jwt jwt,
            @PathVariable UUID idReserva,
            @RequestHeader(value = HttpHeaders.IF_MATCH, required = false) String ifMatch) {
        UUID idCliente = idCliente(jwt);
        validarIfMatch(idCliente, idReserva, ifMatch);
        ReservaResponseDto actualizada = reservaService.cancelar(idCliente, idReserva);
        return ResponseEntity.ok()
                .eTag(ETagUtil.forBooking(actualizada))
                .body(ApiResponse.success("Reserva cancelada correctamente", actualizada));
    }

    @PatchMapping("/{idReserva}/pay")
    public ResponseEntity<ApiResponse<ReservaResponseDto>> payBooking(
            @AuthenticationPrincipal Jwt jwt,
            @PathVariable UUID idReserva,
            @RequestHeader(value = HttpHeaders.IF_MATCH, required = false) String ifMatch) {
        UUID idCliente = idCliente(jwt);
        validarIfMatch(idCliente, idReserva, ifMatch);
        ReservaResponseDto actualizada = reservaService.pagar(idCliente, idReserva);
        return ResponseEntity.ok()
                .eTag(ETagUtil.forBooking(actualizada))
                .body(ApiResponse.success("Reserva pagada correctamente", actualizada));
    }

    private void validarIfMatch(UUID idCliente, UUID idReserva, String ifMatch) {
        if (ifMatch != null && !ifMatch.isBlank()) {
            ReservaResponseDto actual = reservaService.obtener(idCliente, idReserva);
            String currentEtag = ETagUtil.forBooking(actual);
            if (!ETagUtil.matches(ifMatch, currentEtag)) {
                throw new PreconditionFailedException("La reserva fue modificada por otra operación (ETag no coincide)");
            }
        }
    }

    // El claim "sub" del JWT de Supabase es el id del usuario, que coincide con clientes.id_cliente.
    private static UUID idCliente(Jwt jwt) {
        return UUID.fromString(jwt.getSubject());
    }
}
