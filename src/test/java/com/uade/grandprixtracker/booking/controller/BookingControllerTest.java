package com.uade.grandprixtracker.booking.controller;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.*;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.patch;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import com.uade.grandprixtracker.auth.config.SecurityConfig;
import com.uade.grandprixtracker.booking.dto.CheckoutRequestDto;
import com.uade.grandprixtracker.booking.dto.ReservaResponseDto;
import com.uade.grandprixtracker.booking.service.CheckoutFacade;
import com.uade.grandprixtracker.booking.service.IdempotencyStore;
import com.uade.grandprixtracker.booking.service.ReservaService;
import com.uade.grandprixtracker.shared.exception.ResourceNotFoundException;
import com.uade.grandprixtracker.shared.exception.StockInsuficienteException;
import com.uade.grandprixtracker.shared.http.ETagUtil;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.UUID;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.context.annotation.Import;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.security.oauth2.jwt.JwtDecoder;
import org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.JwtRequestPostProcessor;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;

// Pasa por la cadena de filtros de SecurityConfig; el JwtDecoder es un mock y el usuario se simula con jwt().
@WebMvcTest(BookingController.class)
@Import({SecurityConfig.class, IdempotencyStore.class})
class BookingControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @MockitoBean
    private JwtDecoder jwtDecoder;

    @MockitoBean
    private CheckoutFacade checkoutFacade;

    @MockitoBean
    private ReservaService reservaService;

    private UUID idCliente;
    private UUID idEvento;
    private UUID idEntrada;

    @BeforeEach
    void setUp() {
        idCliente = UUID.randomUUID();
        idEvento = UUID.randomUUID();
        idEntrada = UUID.randomUUID();
    }

    // Usuario autenticado con Supabase: el claim "sub" es el id del cliente.
    private JwtRequestPostProcessor usuario() {
        return jwt().jwt(j -> j.subject(idCliente.toString()));
    }

    private String body(int cantidad) {
        return """
                {
                  "idEvento": "%s",
                  "entradas": [{ "idEntrada": "%s", "cantidad": %d }],
                  "pago": { "tipo": "Credito", "ultimos4Digitos": "4242", "fechaExpiracion": "12/28", "proveedorToken": "tok_test" }
                }
                """.formatted(idEvento, idEntrada, cantidad);
    }

    private ReservaResponseDto reserva(UUID idReserva, String codigo, String fechaCompra) {
        UUID idMetodoPago = UUID.randomUUID();
        return new ReservaResponseDto(
                idReserva, codigo, "Pagada", OffsetDateTime.parse(fechaCompra),
                new BigDecimal("1500.00"), true, true, false, idMetodoPago,
                new ReservaResponseDto.MetodoPagoResumen(idMetodoPago, "Credito", "4242"),
                new ReservaResponseDto.EventoResumen(idEvento, 2026, LocalDate.of(2026, 11, 6), LocalDate.of(2026, 11, 8),
                        new ReservaResponseDto.CircuitoResumen("Interlagos",
                                new ReservaResponseDto.CiudadResumen("Sao Paulo",
                                        new ReservaResponseDto.PaisResumen("Brasil", "BR")))),
                List.of(new ReservaResponseDto.EntradaLinea(idEntrada, "Tribuna A", "General", 2,
                        new BigDecimal("350.00"), new BigDecimal("700.00"))),
                List.of(new ReservaResponseDto.HabitacionLinea(UUID.randomUUID(), UUID.randomUUID(), "Hotel Paulista", "Doble",
                        LocalDate.of(2026, 11, 5), LocalDate.of(2026, 11, 9), 4,
                        new BigDecimal("200.00"), new BigDecimal("800.00"))),
                List.of());
    }

    @Test
    void checkout_RequestValida_Devuelve201ConLaReservaYLosCamposNuevos() throws Exception {
        ReservaResponseDto respuesta = reserva(UUID.randomUUID(), "GP-ABCD2345", "2026-10-01T12:00:00Z");
        when(checkoutFacade.checkout(eq(idCliente), any(CheckoutRequestDto.class))).thenReturn(respuesta);

        mockMvc.perform(post("/bookings")
                        .with(usuario())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body(2)))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.message").value("Reserva confirmada"))
                // Contrato previo del POST
                .andExpect(jsonPath("$.data.idReserva").value(respuesta.idReserva().toString()))
                .andExpect(jsonPath("$.data.codigoConfirmacion").value("GP-ABCD2345"))
                .andExpect(jsonPath("$.data.estado").value("Pagada"))
                .andExpect(jsonPath("$.data.fechaCompra").exists())
                .andExpect(jsonPath("$.data.totalUsd").value(1500.00))
                .andExpect(jsonPath("$.data.incluyeEntrada").value(true))
                .andExpect(jsonPath("$.data.incluyeHotel").value(true))
                .andExpect(jsonPath("$.data.incluyeVuelo").value(false))
                .andExpect(jsonPath("$.data.incluyeTransporte").value(false))
                .andExpect(jsonPath("$.data.idMetodoPago").value(respuesta.idMetodoPago().toString()))
                .andExpect(jsonPath("$.data.entradas[0].cantidad").value(2))
                .andExpect(jsonPath("$.data.entradas[0].precioUnitarioUsd").value(350.00))
                .andExpect(jsonPath("$.data.habitaciones[0].hotel").value("Hotel Paulista"))
                .andExpect(jsonPath("$.data.habitaciones[0].cantidadNoches").value(4))
                .andExpect(jsonPath("$.data.vuelos").isArray())
                // Campos nuevos
                .andExpect(jsonPath("$.data.habitaciones[0].idHotel").exists())
                .andExpect(jsonPath("$.data.metodoPago.tipo").value("Credito"))
                .andExpect(jsonPath("$.data.metodoPago.ultimos4Digitos").value("4242"))
                .andExpect(jsonPath("$.data.metodoPago.proveedorToken").doesNotExist())
                .andExpect(jsonPath("$.data.evento.idEvento").value(idEvento.toString()))
                .andExpect(jsonPath("$.data.evento.fechaInicio").value("2026-11-06"))
                .andExpect(jsonPath("$.data.evento.circuito.nombre").value("Interlagos"))
                .andExpect(jsonPath("$.data.evento.circuito.ciudad.nombre").value("Sao Paulo"))
                .andExpect(jsonPath("$.data.evento.circuito.ciudad.pais.codigoIso").value("BR"));
    }

    @Test
    void checkout_CantidadInvalida_Devuelve400() throws Exception {
        mockMvc.perform(post("/bookings")
                        .with(usuario())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body(0)))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.success").value(false));

        verifyNoInteractions(checkoutFacade);
    }

    @Test
    void checkout_CantidadPorEncimaDelTope_Devuelve400() throws Exception {
        mockMvc.perform(post("/bookings")
                        .with(usuario())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body(CheckoutRequestDto.MAX_CANTIDAD + 1)))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.success").value(false));

        verifyNoInteractions(checkoutFacade);
    }

    @Test
    void checkout_CantidadEnElTope_SeAcepta() throws Exception {
        when(checkoutFacade.checkout(eq(idCliente), any(CheckoutRequestDto.class)))
                .thenReturn(reserva(UUID.randomUUID(), "GP-TOPE0001", "2026-10-01T12:00:00Z"));

        mockMvc.perform(post("/bookings")
                        .with(usuario())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body(CheckoutRequestDto.MAX_CANTIDAD)))
                .andExpect(status().isCreated());
    }

    @Test
    void checkout_DemasiadosItems_Devuelve400() throws Exception {
        String entradas = java.util.stream.IntStream.range(0, CheckoutRequestDto.MAX_ITEMS + 1)
                .mapToObj(i -> "{ \"idEntrada\": \"%s\", \"cantidad\": 1 }".formatted(UUID.randomUUID()))
                .collect(java.util.stream.Collectors.joining(","));
        String json = """
                {
                  "idEvento": "%s",
                  "entradas": [%s],
                  "pago": { "tipo": "Credito", "ultimos4Digitos": "4242", "fechaExpiracion": "12/28", "proveedorToken": "tok_test" }
                }
                """.formatted(idEvento, entradas);

        mockMvc.perform(post("/bookings")
                        .with(usuario())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(json))
                .andExpect(status().isBadRequest());

        verifyNoInteractions(checkoutFacade);
    }

    @Test
    void checkout_SinStock_Devuelve409() throws Exception {
        when(checkoutFacade.checkout(eq(idCliente), any(CheckoutRequestDto.class)))
                .thenThrow(new StockInsuficienteException("No hay stock suficiente para la tribuna Tribuna A"));

        mockMvc.perform(post("/bookings")
                        .with(usuario())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body(2)))
                .andExpect(status().isConflict())
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(jsonPath("$.message").value("No hay stock suficiente para la tribuna Tribuna A"));
    }

    @Test
    void getBookings_SinReservas_Devuelve200ConListaVacia() throws Exception {
        when(reservaService.listarPorCliente(idCliente)).thenReturn(List.of());

        mockMvc.perform(get("/bookings").with(usuario()))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data").isArray())
                .andExpect(jsonPath("$.data").isEmpty());
    }

    @Test
    void getBookings_ConReservas_DevuelveLasReservasEnElOrdenDelService() throws Exception {
        when(reservaService.listarPorCliente(idCliente)).thenReturn(List.of(
                reserva(UUID.randomUUID(), "GP-NUEVA234", "2026-10-02T12:00:00Z"),
                reserva(UUID.randomUUID(), "GP-VIEJA234", "2026-09-01T12:00:00Z")));

        mockMvc.perform(get("/bookings").with(usuario()))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.length()").value(2))
                .andExpect(jsonPath("$.data[0].codigoConfirmacion").value("GP-NUEVA234"))
                .andExpect(jsonPath("$.data[1].codigoConfirmacion").value("GP-VIEJA234"));
    }

    @Test
    void getBookings_SubNoUuid_Devuelve400() throws Exception {
        mockMvc.perform(get("/bookings").with(jwt().jwt(j -> j.subject("no-es-un-uuid"))))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.success").value(false));

        verifyNoInteractions(reservaService);
    }

    @Test
    void getBookings_ClienteInexistente_Devuelve404() throws Exception {
        when(reservaService.listarPorCliente(idCliente)).thenThrow(new ResourceNotFoundException("Cliente no encontrado"));

        mockMvc.perform(get("/bookings").with(usuario()))
                .andExpect(status().isNotFound())
                .andExpect(jsonPath("$.message").value("Cliente no encontrado"));
    }

    @Test
    void getBooking_ReservaDelCliente_Devuelve200ConElDetalle() throws Exception {
        UUID idReserva = UUID.randomUUID();
        when(reservaService.obtener(idCliente, idReserva)).thenReturn(reserva(idReserva, "GP-ABCD2345", "2026-10-01T12:00:00Z"));

        mockMvc.perform(get("/bookings/{idReserva}", idReserva).with(usuario()))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.data.idReserva").value(idReserva.toString()))
                .andExpect(jsonPath("$.data.habitaciones[0].fechaCheckIn").value("2026-11-05"))
                .andExpect(jsonPath("$.data.metodoPago.ultimos4Digitos").value("4242"));
    }

    @Test
    void getBooking_ReservaDeOtroClienteOInexistente_Devuelve404() throws Exception {
        UUID idReserva = UUID.randomUUID();
        when(reservaService.obtener(idCliente, idReserva)).thenThrow(new ResourceNotFoundException("Reserva no encontrada"));

        mockMvc.perform(get("/bookings/{idReserva}", idReserva).with(usuario()))
                .andExpect(status().isNotFound())
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(jsonPath("$.message").value("Reserva no encontrada"));
    }

    @Test
    void getBooking_IdReservaNoUuid_Devuelve400() throws Exception {
        mockMvc.perform(get("/bookings/{idReserva}", "123").with(usuario()))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.message").value("Valor inválido para idReserva"));

        verifyNoInteractions(reservaService);
    }

    @Test
    void checkout_ConIdempotencyKey_ReenvioMismoPayloadDevuelve201SinDuplicarYDistintoDevuelve409() throws Exception {
        String key = "idem-" + UUID.randomUUID();
        ReservaResponseDto respuesta = reserva(UUID.randomUUID(), "GP-IDEM1234", "2026-10-01T12:00:00Z");
        when(checkoutFacade.checkout(eq(idCliente), any(CheckoutRequestDto.class))).thenReturn(respuesta);

        mockMvc.perform(post("/bookings")
                        .with(usuario())
                        .header("Idempotency-Key", key)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body(2)))
                .andExpect(status().isCreated())
                .andExpect(header().string(HttpHeaders.ETAG, ETagUtil.forBooking(respuesta)))
                .andExpect(jsonPath("$.data.codigoConfirmacion").value("GP-IDEM1234"));

        mockMvc.perform(post("/bookings")
                        .with(usuario())
                        .header("Idempotency-Key", key)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body(2)))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.data.codigoConfirmacion").value("GP-IDEM1234"));

        verify(checkoutFacade, times(1)).checkout(eq(idCliente), any(CheckoutRequestDto.class));

        mockMvc.perform(post("/bookings")
                        .with(usuario())
                        .header("Idempotency-Key", key)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body(3)))
                .andExpect(status().isConflict())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(409));
    }

    @Test
    void checkout_IdempotencyKeyFormatoInvalido_Devuelve400() throws Exception {
        mockMvc.perform(post("/bookings")
                        .with(usuario())
                        .header("Idempotency-Key", "clave invalida con espacios")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body(1)))
                .andExpect(status().isBadRequest())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(400));

        verifyNoInteractions(checkoutFacade);
    }

    @Test
    void patchCancelYPay_ValidaIfMatchYDevuelveETag() throws Exception {
        UUID idReserva = UUID.randomUUID();
        ReservaResponseDto pagada = reserva(idReserva, "GP-ETAG0001", "2026-10-01T12:00:00Z");
        ReservaResponseDto cancelada = new ReservaResponseDto(
                idReserva, "GP-ETAG0001", "Cancelada", OffsetDateTime.parse("2026-10-01T12:00:00Z"),
                new BigDecimal("1500.00"), true, true, false, false, pagada.idMetodoPago(),
                pagada.metodoPago(), pagada.evento(), pagada.entradas(), pagada.habitaciones(), pagada.vuelos());

        when(reservaService.obtener(idCliente, idReserva)).thenReturn(pagada);
        when(reservaService.cancelar(idCliente, idReserva)).thenReturn(cancelada);
        when(reservaService.pagar(idCliente, idReserva)).thenReturn(pagada);

        String etagActual = ETagUtil.forBooking(pagada);

        // GET incluye ETag
        mockMvc.perform(get("/bookings/{idReserva}", idReserva).with(usuario()))
                .andExpect(status().isOk())
                .andExpect(header().string(HttpHeaders.ETAG, etagActual));

        // If-Match distinto -> 412
        mockMvc.perform(patch("/bookings/{idReserva}/cancel", idReserva)
                        .with(usuario())
                        .header(HttpHeaders.IF_MATCH, "\"0000000000000000\""))
                .andExpect(status().isPreconditionFailed())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(412));

        // If-Match válido -> 200 con nuevo ETag
        mockMvc.perform(patch("/bookings/{idReserva}/cancel", idReserva)
                        .with(usuario())
                        .header(HttpHeaders.IF_MATCH, etagActual))
                .andExpect(status().isOk())
                .andExpect(header().string(HttpHeaders.ETAG, ETagUtil.forBooking(cancelada)))
                .andExpect(jsonPath("$.data.estado").value("Cancelada"));

        // PATCH /pay sin If-Match -> 200
        mockMvc.perform(patch("/bookings/{idReserva}/pay", idReserva).with(usuario()))
                .andExpect(status().isOk())
                .andExpect(header().string(HttpHeaders.ETAG, etagActual));
    }
}
