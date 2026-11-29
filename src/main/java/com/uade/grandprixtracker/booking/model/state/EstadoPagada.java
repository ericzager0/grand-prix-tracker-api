package com.uade.grandprixtracker.booking.model.state;

import com.uade.grandprixtracker.booking.model.Reserva;
import com.uade.grandprixtracker.shared.exception.InvalidStateTransitionException;

public class EstadoPagada implements EstadoReserva {

    @Override
    public String nombre() {
        return Reserva.ESTADO_PAGADA;
    }

    @Override
    public EstadoReserva pagar(Reserva reserva) {
        throw new InvalidStateTransitionException(Reserva.ESTADO_PAGADA, Reserva.ESTADO_PAGADA);
    }

    @Override
    public EstadoReserva cancelar(Reserva reserva) {
        return new EstadoCancelada();
    }

    @Override
    public EstadoReserva marcarPendiente(Reserva reserva) {
        throw new InvalidStateTransitionException(Reserva.ESTADO_PAGADA, Reserva.ESTADO_PENDIENTE);
    }
}
