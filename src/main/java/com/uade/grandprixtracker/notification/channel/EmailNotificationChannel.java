package com.uade.grandprixtracker.notification.channel;

import com.uade.grandprixtracker.notification.strategy.NotificationPayload;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

/**
 * Canal de notificación por Email: simula el despacho de un correo electrónico
 * registrando la operación en los logs del sistema.
 */
@Component
public class EmailNotificationChannel implements NotificationChannel {

    private static final Logger log = LoggerFactory.getLogger(EmailNotificationChannel.class);

    @Override
    public String getChannelName() {
        return "EMAIL";
    }

    @Override
    public void send(NotificationPayload payload) {
        String dispatchMode = payload.isPubSub()
                ? "PUB/SUB (Broadcast)"
                : "PUNTO A PUNTO (Unicast)";
        boolean hasRecipient = payload.isPubSub() || payload.userId() != null;
        int messageLength = payload.message() != null ? payload.message().length() : 0;
        boolean hasMetadata = payload.metadata() != null && !payload.metadata().isBlank();

        log.info(
                "[SIMULACIÓN EMAIL] dispatchMode={}, type={}, isPubSub={}, hasRecipient={}, messageLength={}, hasMetadata={}",
                dispatchMode,
                payload.type(),
                payload.isPubSub(),
                hasRecipient,
                messageLength,
                hasMetadata
        );
    }
}
