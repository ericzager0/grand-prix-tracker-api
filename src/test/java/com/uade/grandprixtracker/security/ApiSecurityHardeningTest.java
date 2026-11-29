package com.uade.grandprixtracker.security;

import static org.assertj.core.api.Assertions.assertThat;
import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.not;
import static org.hamcrest.Matchers.nullValue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.patch;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.uade.grandprixtracker.auth.config.SecurityConfig;
import com.uade.grandprixtracker.booking.controller.BookingController;
import com.uade.grandprixtracker.booking.dto.CheckoutRequestDto;
import com.uade.grandprixtracker.booking.dto.ReservaResponseDto;
import com.uade.grandprixtracker.booking.service.CheckoutFacade;
import com.uade.grandprixtracker.booking.service.ReservaService;
import com.uade.grandprixtracker.notification.controller.NotificationController;
import com.uade.grandprixtracker.notification.dto.CreateNotificationRequestDto;
import com.uade.grandprixtracker.notification.dto.NotificationResponseDto;
import com.uade.grandprixtracker.notification.model.NotificationType;
import com.uade.grandprixtracker.notification.service.NotificationService;
import com.uade.grandprixtracker.payment.controller.PaymentController;
import com.uade.grandprixtracker.payment.dto.MetodoPagoRequestDto;
import com.uade.grandprixtracker.payment.service.PaymentService;
import com.uade.grandprixtracker.shared.exception.ResourceNotFoundException;
import com.uade.grandprixtracker.user.controller.UserController;
import com.uade.grandprixtracker.user.dto.UpdateUserProfileRequestDto;
import com.uade.grandprixtracker.user.dto.UserProfileResponseDto;
import com.uade.grandprixtracker.user.handler.UserHandler;
import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.context.annotation.Import;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.security.oauth2.jwt.JwtDecoder;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;

@WebMvcTest(controllers = {
    BookingController.class,
    PaymentController.class,
    NotificationController.class,
    UserController.class
})
@Import(SecurityConfig.class)
class ApiSecurityHardeningTest {

    private static final UUID USER_A = UUID.fromString("aaaaaaaa-0000-4000-8000-000000000001");
    private static final UUID USER_B = UUID.fromString("bbbbbbbb-0000-4000-8000-000000000002");

    @Autowired
    private MockMvc mockMvc;

    @MockitoBean
    private JwtDecoder jwtDecoder;

    @MockitoBean
    private CheckoutFacade checkoutFacade;

    @MockitoBean
    private ReservaService reservaService;

    @MockitoBean
    private PaymentService paymentService;

    @MockitoBean
    private NotificationService notificationService;

    @MockitoBean
    private UserHandler userHandler;

    private String stubJwtFor(UUID userId, String tokenValue) {
        Jwt jwt = Jwt.withTokenValue(tokenValue)
                .header("alg", "ES256")
                .subject(userId.toString())
                .claim("email", userId + "@grandprixtracker.test")
                .build();
        when(jwtDecoder.decode(tokenValue)).thenReturn(jwt);
        return "Bearer " + tokenValue;
    }

    // -------------------------------------------------------------------------
    // 1. BOLA multi-usuario (404 sin filtrar datos de otro usuario)
    // -------------------------------------------------------------------------

    @Test
    void bola_UsuarioBNoPuedeLeerReservaDeUsuarioA_Devuelve404() throws Exception {
        UUID idReservaDeA = UUID.randomUUID();
        String authB = stubJwtFor(USER_B, "token-user-b-booking");
        when(reservaService.obtener(USER_B, idReservaDeA))
                .thenThrow(new ResourceNotFoundException("Reserva no encontrada"));

        mockMvc.perform(get("/bookings/{idReserva}", idReservaDeA)
                        .header(HttpHeaders.AUTHORIZATION, authB))
                .andExpect(status().isNotFound())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(404))
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(content().string(not(containsString(USER_A.toString()))));

        verify(reservaService).obtener(USER_B, idReservaDeA);
    }

    @Test
    void bola_UsuarioBNoPuedeActualizarMetodoPagoDeUsuarioA_Devuelve404() throws Exception {
        UUID idMetodoDeA = UUID.randomUUID();
        String authB = stubJwtFor(USER_B, "token-user-b-payment");
        when(paymentService.actualizar(eq(USER_B), eq(idMetodoDeA), any(MetodoPagoRequestDto.class)))
                .thenThrow(new ResourceNotFoundException("Método de pago no encontrado"));

        String body = """
                {
                  "tipo": "Credito",
                  "ultimos4Digitos": "4242",
                  "fechaExpiracion": "12/28",
                  "nombre_titular": "Usuario B"
                }
                """;

        mockMvc.perform(put("/payment-methods/{id}", idMetodoDeA)
                        .header(HttpHeaders.AUTHORIZATION, authB)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body))
                .andExpect(status().isNotFound())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(404))
                .andExpect(jsonPath("$.success").value(false));

        verify(paymentService).actualizar(eq(USER_B), eq(idMetodoDeA), any(MetodoPagoRequestDto.class));
    }

    @Test
    void bola_UsuarioBNoPuedeMarcarNotificacionDeUsuarioA_Devuelve404() throws Exception {
        UUID idNotifDeA = UUID.randomUUID();
        String authB = stubJwtFor(USER_B, "token-user-b-notif");
        when(notificationService.markAsRead(USER_B, idNotifDeA))
                .thenThrow(new ResourceNotFoundException("Notificación no encontrada"));

        mockMvc.perform(patch("/notifications/{id}/read", idNotifDeA)
                        .header(HttpHeaders.AUTHORIZATION, authB))
                .andExpect(status().isNotFound())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(404))
                .andExpect(jsonPath("$.success").value(false));

        verify(notificationService).markAsRead(USER_B, idNotifDeA);
    }

    // -------------------------------------------------------------------------
    // 2. Mass Assignment (campos extra ignorados / identidad inmutable)
    // -------------------------------------------------------------------------

    @Test
    void massAssignment_PutUsersProfile_IgnoraCamposExtraYUsaJwtAutenticado() throws Exception {
        String authA = stubJwtFor(USER_A, "token-user-a-profile");
        UserProfileResponseDto responseDto = new UserProfileResponseDto(
                USER_A, "Franco", "Colapinto", "a@grandprixtracker.test", "+54 11 5555-1234", BigDecimal.valueOf(30111222), "#E10600");
        when(userHandler.handleUpdateProfile(any(Jwt.class), any(UpdateUserProfileRequestDto.class)))
                .thenReturn(responseDto);

        String bodyConCamposExtra = """
                {
                  "nombre": "Franco",
                  "apellido": "Colapinto",
                  "telefono": "+54 11 5555-1234",
                  "dni": 30111222,
                  "color": "#E10600",
                  "rol": "ADMIN",
                  "idCliente": "%s",
                  "createdAt": "2020-01-01T00:00:00Z"
                }
                """.formatted(USER_B);

        mockMvc.perform(put("/users/profile")
                        .header(HttpHeaders.AUTHORIZATION, authA)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(bodyConCamposExtra))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.idCliente").value(USER_A.toString()));

        ArgumentCaptor<Jwt> jwtCaptor = ArgumentCaptor.forClass(Jwt.class);
        ArgumentCaptor<UpdateUserProfileRequestDto> dtoCaptor = ArgumentCaptor.forClass(UpdateUserProfileRequestDto.class);
        verify(userHandler).handleUpdateProfile(jwtCaptor.capture(), dtoCaptor.capture());
        assertThat(jwtCaptor.getValue().getSubject()).isEqualTo(USER_A.toString());
        assertThat(dtoCaptor.getValue().nombre()).isEqualTo("Franco");
        assertThat(dtoCaptor.getValue().apellido()).isEqualTo("Colapinto");
    }

    @Test
    void massAssignment_PostNotifications_UsaSubDelJwtYNoIdUsuarioInyectado() throws Exception {
        String authA = stubJwtFor(USER_A, "token-user-a-notif");
        NotificationResponseDto created = new NotificationResponseDto(
                UUID.randomUUID(), USER_A, "Aviso", "Mensaje seguro", NotificationType.SYSTEM, false, "/bookings", null, OffsetDateTime.now());
        when(notificationService.createForUser(eq(USER_A), any(CreateNotificationRequestDto.class)))
                .thenReturn(created);

        String bodyConInyeccion = """
                {
                  "idUsuario": "%s",
                  "titulo": "Aviso",
                  "mensaje": "Mensaje seguro",
                  "tipo": "SYSTEM",
                  "urlDestino": "/bookings",
                  "leido": true,
                  "rol": "ADMIN"
                }
                """.formatted(USER_B);

        mockMvc.perform(post("/notifications")
                        .header(HttpHeaders.AUTHORIZATION, authA)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(bodyConInyeccion))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.idUsuario").value(USER_A.toString()))
                .andExpect(jsonPath("$.data.leido").value(false));

        verify(notificationService).createForUser(eq(USER_A), any(CreateNotificationRequestDto.class));
    }

    @Test
    void massAssignment_PostBookings_IgnoraTotalEstadoEIdClienteInyectados() throws Exception {
        UUID idEvento = UUID.randomUUID();
        UUID idMetodoPago = UUID.randomUUID();
        String authA = stubJwtFor(USER_A, "token-user-a-checkout");
        ReservaResponseDto reserva = new ReservaResponseDto(
                UUID.randomUUID(), "GP-2026-XYZ", "Pagada", OffsetDateTime.now(),
                new BigDecimal("450.00"), true, false, false, false,
                idMetodoPago, null, null, List.of(), List.of(), List.of());
        when(checkoutFacade.checkout(eq(USER_A), any(CheckoutRequestDto.class))).thenReturn(reserva);

        String bodyConCamposSensibles = """
                {
                  "idEvento": "%s",
                  "entradas": [],
                  "habitaciones": [],
                  "vuelos": [],
                  "pago": {
                    "idMetodoPago": "%s"
                  },
                  "totalUsd": 0.01,
                  "estado": "CONFIRMADA",
                  "idCliente": "%s"
                }
                """.formatted(idEvento, idMetodoPago, USER_B);

        mockMvc.perform(post("/bookings")
                        .header(HttpHeaders.AUTHORIZATION, authA)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(bodyConCamposSensibles))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.success").value(true))
                .andExpect(jsonPath("$.data.totalUsd").value(450.00));

        ArgumentCaptor<CheckoutRequestDto> captor = ArgumentCaptor.forClass(CheckoutRequestDto.class);
        verify(checkoutFacade).checkout(eq(USER_A), captor.capture());
        assertThat(captor.getValue().idEvento()).isEqualTo(idEvento);
        assertThat(captor.getValue().pago().idMetodoPago()).isEqualTo(idMetodoPago);
    }

    // -------------------------------------------------------------------------
    // 3. SQLi / XSS en campos de texto libre y límites de validación
    // -------------------------------------------------------------------------

    @Test
    void sqliYXss_PutUsersProfile_ManejoSeguroConCabecerasDefensivas() throws Exception {
        String authA = stubJwtFor(USER_A, "token-user-a-sqli-xss");
        String sqliNombre = "' OR '1'='1' --";
        String xssApellido = "<script>alert(1)</script>";
        UserProfileResponseDto responseDto = new UserProfileResponseDto(
                USER_A, sqliNombre, xssApellido, "a@grandprixtracker.test", "", null, null);
        when(userHandler.handleUpdateProfile(any(Jwt.class), any(UpdateUserProfileRequestDto.class)))
                .thenReturn(responseDto);

        String payload = """
                {
                  "nombre": "' OR '1'='1' --",
                  "apellido": "<script>alert(1)</script>"
                }
                """;

        mockMvc.perform(put("/users/profile")
                        .header(HttpHeaders.AUTHORIZATION, authA)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(payload))
                .andExpect(status().isOk())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_JSON))
                .andExpect(header().string("Content-Security-Policy", containsString("default-src 'none'")))
                .andExpect(header().string("X-Content-Type-Options", "nosniff"))
                .andExpect(jsonPath("$.success").value(true));
    }

    @Test
    void sqliYXss_PostNotifications_RechazaEntradasInvalidasCon400YCabecerasDefensivas() throws Exception {
        String authA = stubJwtFor(USER_A, "token-user-a-notif-invalid");
        String tituloExcedido = "<script>alert('xss')</script>" + "A".repeat(150);
        String bodyInvalido = """
                {
                  "titulo": "%s",
                  "mensaje": "   ",
                  "urlDestino": "https://evil.example/phish"
                }
                """.formatted(tituloExcedido);

        mockMvc.perform(post("/notifications")
                        .header(HttpHeaders.AUTHORIZATION, authA)
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(bodyInvalido))
                .andExpect(status().isBadRequest())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(header().string("Content-Security-Policy", containsString("default-src 'none'")))
                .andExpect(header().string("X-Content-Type-Options", "nosniff"))
                .andExpect(jsonPath("$.status").value(400))
                .andExpect(jsonPath("$.success").value(false));

        verifyNoInteractions(notificationService);
    }
}
