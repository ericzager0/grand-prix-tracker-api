package com.uade.grandprixtracker.shared.exception;

import java.util.stream.Collectors;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpStatus;
import org.springframework.http.HttpStatusCode;
import org.springframework.http.MediaType;
import org.springframework.http.ProblemDetail;
import org.springframework.http.ResponseEntity;
import org.springframework.http.converter.HttpMessageNotReadableException;
import org.springframework.web.ErrorResponse;
import org.springframework.web.HttpRequestMethodNotSupportedException;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.MissingRequestHeaderException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.method.annotation.MethodArgumentTypeMismatchException;
import org.springframework.web.servlet.resource.NoResourceFoundException;

/**
 * Traduce las excepciones a respuestas RFC 9457 (application/problem+json) manteniendo
 * los campos de extensión success=false y message para retrocompatibilidad.
 * Regla: al cliente nunca le llega detalle interno (mensajes de excepción inesperados, SQL, URLs de
 * otros servicios, stack traces). Ese detalle va solo al log del servidor.
 */
@RestControllerAdvice
public class GlobalExceptionHandler {

    private static final Logger log = LoggerFactory.getLogger(GlobalExceptionHandler.class);

    static final String MENSAJE_ERROR_INTERNO = "Ha ocurrido un error interno. Intentá de nuevo más tarde.";
    static final String MENSAJE_SERVICIO_EXTERNO =
            "El servicio de entradas no está disponible en este momento. Intentá de nuevo en unos minutos.";

    @ExceptionHandler(ResourceNotFoundException.class)
    public ResponseEntity<ProblemDetail> handleResourceNotFoundException(ResourceNotFoundException ex) {
        return problemResponse(HttpStatus.NOT_FOUND, "Recurso no encontrado", ex.getMessage(), "resource-not-found");
    }

    @ExceptionHandler(StockInsuficienteException.class)
    public ResponseEntity<ProblemDetail> handleStockInsuficienteException(StockInsuficienteException ex) {
        return problemResponse(HttpStatus.CONFLICT, "Stock insuficiente", ex.getMessage(), "insufficient-stock");
    }

    @ExceptionHandler(InvalidStateTransitionException.class)
    public ResponseEntity<ProblemDetail> handleInvalidStateTransitionException(InvalidStateTransitionException ex) {
        return problemResponse(HttpStatus.CONFLICT, "Transición de estado inválida", ex.getMessage(), "invalid-state-transition");
    }

    @ExceptionHandler(IdempotencyConflictException.class)
    public ResponseEntity<ProblemDetail> handleIdempotencyConflictException(IdempotencyConflictException ex) {
        return problemResponse(HttpStatus.CONFLICT, "Conflicto de idempotencia", ex.getMessage(), "idempotency-conflict");
    }

    @ExceptionHandler(PreconditionFailedException.class)
    public ResponseEntity<ProblemDetail> handlePreconditionFailedException(PreconditionFailedException ex) {
        return problemResponse(HttpStatus.PRECONDITION_FAILED, "Precondición fallida", ex.getMessage(), "precondition-failed");
    }

    // Las reglas de negocio lanzan IllegalArgumentException con mensajes pensados para el usuario.
    @ExceptionHandler(IllegalArgumentException.class)
    public ResponseEntity<ProblemDetail> handleIllegalArgumentException(IllegalArgumentException ex) {
        return problemResponse(HttpStatus.BAD_REQUEST, "Solicitud inválida", ex.getMessage(), "bad-request");
    }

    // El sistema externo falló: 503 con texto genérico; el detalle técnico queda en el log.
    @ExceptionHandler(ServicioExternoException.class)
    public ResponseEntity<ProblemDetail> handleServicioExternoException(ServicioExternoException ex) {
        log.warn("Falla de servicio externo: {}", ex.getMessage(), ex);
        return problemResponse(HttpStatus.SERVICE_UNAVAILABLE, "Servicio no disponible", MENSAJE_SERVICIO_EXTERNO, "service-unavailable");
    }

    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<ProblemDetail> handleMethodArgumentNotValidException(MethodArgumentNotValidException ex) {
        String errores = ex.getBindingResult().getFieldErrors().stream()
                .map(error -> error.getField() + ": " + error.getDefaultMessage())
                .collect(Collectors.joining("; "));
        return problemResponse(HttpStatus.BAD_REQUEST, "Error de validación", "Datos inválidos: " + errores, "validation-error");
    }

    @ExceptionHandler(HttpMessageNotReadableException.class)
    public ResponseEntity<ProblemDetail> handleHttpMessageNotReadableException(HttpMessageNotReadableException ex) {
        return problemResponse(HttpStatus.BAD_REQUEST, "Cuerpo inválido",
                "El cuerpo de la request es inválido o tiene un formato incorrecto", "malformed-body");
    }

    @ExceptionHandler(MissingRequestHeaderException.class)
    public ResponseEntity<ProblemDetail> handleMissingRequestHeaderException(MissingRequestHeaderException ex) {
        return problemResponse(HttpStatus.BAD_REQUEST, "Header faltante",
                "Falta el header requerido: " + ex.getHeaderName(), "missing-header");
    }

    @ExceptionHandler(MethodArgumentTypeMismatchException.class)
    public ResponseEntity<ProblemDetail> handleMethodArgumentTypeMismatchException(MethodArgumentTypeMismatchException ex) {
        return problemResponse(HttpStatus.BAD_REQUEST, "Parámetro inválido",
                "Valor inválido para " + ex.getName(), "invalid-parameter");
    }

    // Ruta inexistente: sin esto caía en el handler genérico y respondía 500.
    @ExceptionHandler(NoResourceFoundException.class)
    public ResponseEntity<ProblemDetail> handleNoResourceFoundException(NoResourceFoundException ex) {
        return problemResponse(HttpStatus.NOT_FOUND, "Recurso no encontrado", "Recurso no encontrado", "resource-not-found");
    }

    @ExceptionHandler(HttpRequestMethodNotSupportedException.class)
    public ResponseEntity<ProblemDetail> handleHttpRequestMethodNotSupportedException(HttpRequestMethodNotSupportedException ex) {
        return problemResponse(HttpStatus.METHOD_NOT_ALLOWED, "Método no permitido",
                "Método no permitido para este recurso", "method-not-allowed");
    }

    @ExceptionHandler(Exception.class)
    public ResponseEntity<ProblemDetail> handleGenericException(Exception ex) {
        // Errores estándar de Spring MVC (parámetro faltante, Content-Type no soportado, etc.):
        // traen su propio status 4xx; se respeta, con un mensaje genérico.
        if (ex instanceof ErrorResponse errorResponse && errorResponse.getStatusCode().is4xxClientError()) {
            HttpStatusCode status = errorResponse.getStatusCode();
            return problemResponse(status, "Solicitud inválida", "Request inválida (" + status.value() + ")", "client-error");
        }

        log.error("Error no controlado: {}", ex.getMessage(), ex);
        return problemResponse(HttpStatus.INTERNAL_SERVER_ERROR, "Error interno", MENSAJE_ERROR_INTERNO, "internal-error");
    }

    private static ResponseEntity<ProblemDetail> problemResponse(
            HttpStatusCode status, String title, String detail, String errorTypeSlug) {
        ProblemDetail problem = ProblemDetailFactory.build(status, title, detail, errorTypeSlug);
        return ResponseEntity.status(status)
                .contentType(MediaType.APPLICATION_PROBLEM_JSON)
                .body(problem);
    }
}
