package com.uade.grandprixtracker.notification;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatCode;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.verify;

import com.uade.grandprixtracker.notification.channel.EmailNotificationChannel;
import com.uade.grandprixtracker.notification.controller.NotificationEventDemoController;
import com.uade.grandprixtracker.notification.dto.SimulateBookingEventDto;
import com.uade.grandprixtracker.notification.dto.SimulateOfferEventDto;
import com.uade.grandprixtracker.notification.dto.SimulatePurchaseStatusEventDto;
import com.uade.grandprixtracker.notification.email.BrevoProperties;
import com.uade.grandprixtracker.notification.event.BookingConfirmedEvent;
import com.uade.grandprixtracker.notification.event.OfferPublishedEvent;
import com.uade.grandprixtracker.notification.event.PurchaseStatus;
import com.uade.grandprixtracker.notification.event.PurchaseStatusChangedEvent;
import com.uade.grandprixtracker.notification.model.DeliveryMode;
import com.uade.grandprixtracker.notification.model.NotificationType;
import com.uade.grandprixtracker.notification.strategy.NotificationPayload;
import com.uade.grandprixtracker.notification.strategy.PurchaseStatusNotificationStrategy;
import com.uade.grandprixtracker.shared.response.ApiResponse;
import java.math.BigDecimal;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.http.ResponseEntity;

class NotificationComponentsCoverageTest {

    @Test
    void brevoProperties_IsConfigured_ValidaTodasLasCombinaciones() {
        assertThat(new BrevoProperties("api-key-val", "noreply@test.com", "GP Tracker").isConfigured()).isTrue();
        assertThat(new BrevoProperties(null, "noreply@test.com", "GP Tracker").isConfigured()).isFalse();
        assertThat(new BrevoProperties("   ", "noreply@test.com", "GP Tracker").isConfigured()).isFalse();
        assertThat(new BrevoProperties("api-key-val", null, "GP Tracker").isConfigured()).isFalse();
        assertThat(new BrevoProperties("api-key-val", "  ", "GP Tracker").isConfigured()).isFalse();
    }

    @Test
    void emailNotificationChannel_SoportaPubSubYPointToPointConYSinUsuario() {
        EmailNotificationChannel channel = new EmailNotificationChannel();
        assertThat(channel.getChannelName()).isEqualTo("EMAIL");

        NotificationPayload pubSub = new NotificationPayload(
                null, "Oferta", "Promo GP", NotificationType.OFFER, "/offers", "{}", DeliveryMode.PUB_SUB);
        NotificationPayload unicast = new NotificationPayload(
                UUID.randomUUID(), "Reserva", "Confirmada", NotificationType.ORDER_CONFIRMATION, "/bookings", "{}", DeliveryMode.POINT_TO_POINT);
        NotificationPayload anon = new NotificationPayload(
                null, "Aviso", "Sin destino", NotificationType.SYSTEM, null, null, DeliveryMode.POINT_TO_POINT);

        assertThatCode(() -> channel.send(pubSub)).doesNotThrowAnyException();
        assertThatCode(() -> channel.send(unicast)).doesNotThrowAnyException();
        assertThatCode(() -> channel.send(anon)).doesNotThrowAnyException();
        assertThat(pubSub.isPubSub()).isTrue();
        assertThat(unicast.isPubSub()).isFalse();
        assertThat(anon.userId()).isNull();
    }

    @Test
    void purchaseStatusStrategy_CubreTodosLosEstadosYNullPurchaseId() {
        PurchaseStatusNotificationStrategy strategy = new PurchaseStatusNotificationStrategy();
        UUID userId = UUID.randomUUID();
        UUID purchaseId = UUID.randomUUID();

        assertThat(strategy.supports("otro-evento")).isFalse();
        assertThat(strategy.supports(new PurchaseStatusChangedEvent(
                purchaseId, userId, "Gorra F1", PurchaseStatus.PENDING, PurchaseStatus.APPROVED, BigDecimal.TEN)))
                .isTrue();

        for (PurchaseStatus status : PurchaseStatus.values()) {
            NotificationPayload payload = strategy.createPayload(new PurchaseStatusChangedEvent(
                    purchaseId, userId, "Entrada Tribuna", PurchaseStatus.PENDING, status, BigDecimal.valueOf(250)));
            assertThat(payload.userId()).isEqualTo(userId);
            assertThat(payload.title()).contains(purchaseId.toString().substring(0, 8));
            assertThat(payload.destinationUrl()).isEqualTo("/purchases/" + purchaseId);
        }

        NotificationPayload nullIdPayload = strategy.createPayload(new PurchaseStatusChangedEvent(
                null, userId, "Entrada Tribuna", PurchaseStatus.PENDING, PurchaseStatus.PENDING, BigDecimal.valueOf(100)));
        assertThat(nullIdPayload.destinationUrl()).isEqualTo("/purchases/");
    }

    @Test
    void notificationEventDemoController_PublicaEventosConValoresExplicitoYDefaults() {
        ApplicationEventPublisher publisher = mock(ApplicationEventPublisher.class);
        NotificationEventDemoController controller = new NotificationEventDemoController(publisher);
        UUID userId = UUID.randomUUID();

        ResponseEntity<ApiResponse<String>> offerExplicit = controller.triggerOfferEvent(
                new SimulateOfferEventDto("Promo", "Desc", 30, userId, "/promo"));
        assertThat(offerExplicit.getStatusCode().value()).isEqualTo(200);

        ResponseEntity<ApiResponse<String>> offerDefaults = controller.triggerOfferEvent(
                new SimulateOfferEventDto(null, null, null, null, null));
        assertThat(offerDefaults.getStatusCode().value()).isEqualTo(200);

        ResponseEntity<ApiResponse<String>> bookingExplicit = controller.triggerBookingEvent(
                new SimulateBookingEventDto(userId, "GP Brasil", 4, BigDecimal.valueOf(900)));
        assertThat(bookingExplicit.getStatusCode().value()).isEqualTo(200);

        ResponseEntity<ApiResponse<String>> bookingDefaults = controller.triggerBookingEvent(
                new SimulateBookingEventDto(null, null, null, null));
        assertThat(bookingDefaults.getStatusCode().value()).isEqualTo(200);

        ResponseEntity<ApiResponse<String>> statusExplicit = controller.triggerPurchaseStatusEvent(
                new SimulatePurchaseStatusEventDto(userId, "Paddock", PurchaseStatus.PENDING, PurchaseStatus.APPROVED, BigDecimal.valueOf(500)));
        assertThat(statusExplicit.getStatusCode().value()).isEqualTo(200);

        ResponseEntity<ApiResponse<String>> statusDefaults = controller.triggerPurchaseStatusEvent(
                new SimulatePurchaseStatusEventDto(null, null, PurchaseStatus.PENDING, PurchaseStatus.CANCELLED, null));
        assertThat(statusDefaults.getStatusCode().value()).isEqualTo(200);

        ArgumentCaptor<Object> captor = ArgumentCaptor.forClass(Object.class);
        verify(publisher, org.mockito.Mockito.times(6)).publishEvent(captor.capture());
        assertThat(captor.getAllValues().get(0)).isInstanceOf(OfferPublishedEvent.class);
        assertThat(captor.getAllValues().get(2)).isInstanceOf(BookingConfirmedEvent.class);
        assertThat(captor.getAllValues().get(4)).isInstanceOf(PurchaseStatusChangedEvent.class);
    }
}
