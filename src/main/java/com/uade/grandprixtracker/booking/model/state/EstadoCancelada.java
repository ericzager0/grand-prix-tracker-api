package com.uade.grandprixtracker.booking.model.state;

import com.uade.grandprixtracker.booking.model.Reserva;
import com.uade.grandprixtracker.shared.exception.InvalidStateTransitionException;

public class EstadoCancelada implements EstadoReserva {

    @Override
    public String nombre() {
        return Reserva.ESTADO_CANCELADA;
    }

    @Override
    public EstadoReserva pagar(Reserva reserva) {
        throw new InvalidStateTransitionException(Reserva.ESTADO_CANCELADA, Reserva.ESTADO_PAGADA);
    }

    @Override
    public EstadoReserva cancelar(Reserva reserva) {
        throw new InvalidStateTransitionException(Reserva.ESTADO_CANCELADA, Reserva.ESTADO_CANCELADA);
    }

    @Override
    public EstadoReserva marcarPendiente(Reserva reserva) {
        throw new InvalidStateTransitionException(Reserva.ESTADO_CANCELADA, Reserva.ESTADO_PENDIENTE);
    }
}
