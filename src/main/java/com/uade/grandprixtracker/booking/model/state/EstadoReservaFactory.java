package com.uade.grandprixtracker.booking.model.state;

import com.uade.grandprixtracker.booking.model.Reserva;
import com.uade.grandprixtracker.shared.exception.InvalidStateTransitionException;

public final class EstadoReservaFactory {

    private EstadoReservaFactory() {
    }

    public static EstadoReserva desde(String estado) {
        if (Reserva.ESTADO_PENDIENTE.equals(estado)) {
            return new EstadoPendiente();
        }
        if (Reserva.ESTADO_PAGADA.equals(estado)) {
            return new EstadoPagada();
        }
        if (Reserva.ESTADO_CANCELADA.equals(estado)) {
            return new EstadoCancelada();
        }
        throw new InvalidStateTransitionException("Estado de reserva desconocido: " + estado);
    }
}
