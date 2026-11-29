package com.uade.grandprixtracker.booking;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.patch;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.uade.grandprixtracker.booking.controller.BookingController;
import com.uade.grandprixtracker.booking.model.Reserva;
import com.uade.grandprixtracker.booking.service.CheckoutFacade;
import com.uade.grandprixtracker.booking.service.ReservaService;
import com.uade.grandprixtracker.shared.exception.GlobalExceptionHandler;
import com.uade.grandprixtracker.shared.exception.InvalidStateTransitionException;
import java.time.OffsetDateTime;
import java.util.UUID;
import java.util.stream.Stream;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.Arguments;
import org.junit.jupiter.params.provider.MethodSource;
import org.springframework.core.MethodParameter;
import org.springframework.http.MediaType;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.bind.support.WebDataBinderFactory;
import org.springframework.web.context.request.NativeWebRequest;
import org.springframework.web.method.support.HandlerMethodArgumentResolver;
import org.springframework.web.method.support.ModelAndViewContainer;

class ReservaStateTransitionTest {

    static Stream<Arguments> transicionesValidas() {
        return Stream.of(
                Arguments.of(Reserva.ESTADO_PENDIENTE, Reserva.ESTADO_PAGADA),
                Arguments.of(Reserva.ESTADO_PENDIENTE, Reserva.ESTADO_CANCELADA),
                Arguments.of(Reserva.ESTADO_PAGADA, Reserva.ESTADO_CANCELADA)
        );
    }

    static Stream<Arguments> transicionesInvalidas() {
        return Stream.of(
                Arguments.of(Reserva.ESTADO_PENDIENTE, Reserva.ESTADO_PENDIENTE),
                Arguments.of(Reserva.ESTADO_PAGADA, Reserva.ESTADO_PAGADA),
                Arguments.of(Reserva.ESTADO_PAGADA, Reserva.ESTADO_PENDIENTE),
                Arguments.of(Reserva.ESTADO_CANCELADA, Reserva.ESTADO_PAGADA),
                Arguments.of(Reserva.ESTADO_CANCELADA, Reserva.ESTADO_CANCELADA),
                Arguments.of(Reserva.ESTADO_CANCELADA, Reserva.ESTADO_PENDIENTE),
                Arguments.of(Reserva.ESTADO_PENDIENTE, "Desconocido"),
                Arguments.of("EstadoInvalido", Reserva.ESTADO_PAGADA),
                Arguments.of(null, Reserva.ESTADO_CANCELADA)
        );
    }

    static Stream<Arguments> endpointsTransicionesInvalidas() {
        return Stream.of(
                Arguments.of("/bookings/{id}/pay", Reserva.ESTADO_PAGADA, Reserva.ESTADO_PAGADA),
                Arguments.of("/bookings/{id}/pay", Reserva.ESTADO_CANCELADA, Reserva.ESTADO_PAGADA),
                Arguments.of("/bookings/{id}/cancel", Reserva.ESTADO_CANCELADA, Reserva.ESTADO_CANCELADA)
        );
    }

    @ParameterizedTest
    @MethodSource("transicionesValidas")
    void transicionValida_ActualizaEstado(String estadoInicial, String estadoDestino) {
        Reserva reserva = new Reserva(null, null, null, "GP-12345678", estadoInicial, OffsetDateTime.now());

        reserva.transicionarA(estadoDestino);

        assertEquals(estadoDestino, reserva.getEstado());
    }

    @ParameterizedTest
    @MethodSource("transicionesInvalidas")
    void transicionInvalida_LanzaExcepcionYNoMutaEstado(String estadoInicial, String estadoDestino) {
        Reserva reserva = new Reserva(null, null, null, "GP-12345678", estadoInicial, OffsetDateTime.now());

        assertThrows(InvalidStateTransitionException.class, () -> reserva.transicionarA(estadoDestino));
        assertEquals(estadoInicial, reserva.getEstado());
    }

    @Test
    void metodosDirectos_PagarCancelarYMarcarPendiente_RespetanReglasDeEstado() {
        Reserva pendiente = new Reserva(null, null, null, "GP-11111111", Reserva.ESTADO_PENDIENTE, OffsetDateTime.now());
        assertThrows(InvalidStateTransitionException.class, pendiente::marcarPendiente);
        pendiente.pagar();
        assertEquals(Reserva.ESTADO_PAGADA, pendiente.getEstado());
        assertThrows(InvalidStateTransitionException.class, pendiente::pagar);
        assertThrows(InvalidStateTransitionException.class, pendiente::marcarPendiente);
        pendiente.cancelar();
        assertEquals(Reserva.ESTADO_CANCELADA, pendiente.getEstado());
        assertThrows(InvalidStateTransitionException.class, pendiente::cancelar);
        assertThrows(InvalidStateTransitionException.class, pendiente::pagar);
        assertThrows(InvalidStateTransitionException.class, pendiente::marcarPendiente);
    }

    @ParameterizedTest
    @MethodSource("endpointsTransicionesInvalidas")
    void patchEndpoint_TransicionInvalida_Devuelve409ProblemJson(
            String endpointTemplate, String estadoActual, String estadoDestino) throws Exception {
        UUID idCliente = UUID.randomUUID();
        UUID idReserva = UUID.randomUUID();
        CheckoutFacade checkoutFacade = mock(CheckoutFacade.class);
        ReservaService reservaService = mock(ReservaService.class);

        InvalidStateTransitionException ex = new InvalidStateTransitionException(estadoActual, estadoDestino);
        if (endpointTemplate.endsWith("/pay")) {
            when(reservaService.pagar(idCliente, idReserva)).thenThrow(ex);
        } else {
            when(reservaService.cancelar(idCliente, idReserva)).thenThrow(ex);
        }

        Jwt jwt = Jwt.withTokenValue("tok")
                .header("alg", "ES256")
                .subject(idCliente.toString())
                .build();

        MockMvc mockMvc = MockMvcBuilders.standaloneSetup(new BookingController(checkoutFacade, reservaService))
                .setControllerAdvice(new GlobalExceptionHandler())
                .setCustomArgumentResolvers(new HandlerMethodArgumentResolver() {
                    @Override
                    public boolean supportsParameter(MethodParameter parameter) {
                        return Jwt.class.isAssignableFrom(parameter.getParameterType());
                    }

                    @Override
                    public Object resolveArgument(MethodParameter parameter, ModelAndViewContainer mavContainer,
                                                  NativeWebRequest webRequest, WebDataBinderFactory binderFactory) {
                        return jwt;
                    }
                })
                .build();

        mockMvc.perform(patch(endpointTemplate, idReserva))
                .andExpect(status().isConflict())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(409))
                .andExpect(jsonPath("$.title").value("Transición de estado inválida"))
                .andExpect(jsonPath("$.success").value(false));
    }
}
