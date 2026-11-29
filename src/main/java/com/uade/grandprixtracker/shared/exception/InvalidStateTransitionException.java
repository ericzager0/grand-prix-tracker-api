package com.uade.grandprixtracker.shared.exception;

public class InvalidStateTransitionException extends RuntimeException {

    public InvalidStateTransitionException(String message) {
        super(message);
    }

    public InvalidStateTransitionException(String estadoActual, String estadoDestino) {
        super("Transición de estado inválida: no se puede pasar de '" + estadoActual + "' a '" + estadoDestino + "'");
    }
}
