package com.uade.grandprixtracker.booking.model.state;

import com.uade.grandprixtracker.booking.model.Reserva;
import com.uade.grandprixtracker.shared.exception.InvalidStateTransitionException;

public class EstadoPendiente implements EstadoReserva {

    @Override
    public String nombre() {
        return Reserva.ESTADO_PENDIENTE;
    }

    @Override
    public EstadoReserva pagar(Reserva reserva) {
        return new EstadoPagada();
    }

    @Override
    public EstadoReserva cancelar(Reserva reserva) {
        return new EstadoCancelada();
    }

    @Override
    public EstadoReserva marcarPendiente(Reserva reserva) {
        throw new InvalidStateTransitionException(Reserva.ESTADO_PENDIENTE, Reserva.ESTADO_PENDIENTE);
    }
}
