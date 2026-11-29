package com.uade.grandprixtracker.booking.model.state;

import com.uade.grandprixtracker.booking.model.Reserva;
import com.uade.grandprixtracker.shared.exception.InvalidStateTransitionException;

public interface EstadoReserva {

    String nombre();

    EstadoReserva pagar(Reserva reserva);

    EstadoReserva cancelar(Reserva reserva);

    EstadoReserva marcarPendiente(Reserva reserva);

    default EstadoReserva transicionarA(Reserva reserva, String estadoDestino) {
        if (Reserva.ESTADO_PAGADA.equals(estadoDestino)) {
            return pagar(reserva);
        }
        if (Reserva.ESTADO_CANCELADA.equals(estadoDestino)) {
            return cancelar(reserva);
        }
        if (Reserva.ESTADO_PENDIENTE.equals(estadoDestino)) {
            return marcarPendiente(reserva);
        }
        throw new InvalidStateTransitionException("Estado de reserva desconocido: " + estadoDestino);
    }
}
