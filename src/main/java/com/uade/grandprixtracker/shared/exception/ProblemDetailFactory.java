package com.uade.grandprixtracker.shared.exception;

import java.net.URI;
import java.util.LinkedHashMap;
import java.util.Map;
import org.springframework.http.HttpStatusCode;
import org.springframework.http.ProblemDetail;

/**
 * Construye respuestas de error RFC 9457 (application/problem+json) preservando extension members
 * (success=false, message=detail) para retrocompatibilidad con clientes y tests existentes.
 */
public final class ProblemDetailFactory {

    private static final String BASE_PROBLEM_URI = "https://api.grandprixtracker.com/problems/";

    private ProblemDetailFactory() {
    }

    public static ProblemDetail build(HttpStatusCode status, String title, String detail, String errorTypeSlug) {
        ProblemDetail problem = ProblemDetail.forStatusAndDetail(status, detail);
        problem.setType(URI.create(BASE_PROBLEM_URI + errorTypeSlug));
        problem.setTitle(title);
        problem.setProperty("success", false);
        problem.setProperty("message", detail);
        return problem;
    }

    /**
     * Convierte un {@link ProblemDetail} a un mapa plano RFC 9457 para serialización directa vía JsonMapper
     * en filtros/handlers de servlet sin depender de mixins de Jackson.
     */
    public static Map<String, Object> toFlatMap(ProblemDetail problem) {
        Map<String, Object> map = new LinkedHashMap<>();
        map.put("type", problem.getType() != null ? problem.getType().toString() : "about:blank");
        map.put("title", problem.getTitle());
        map.put("status", problem.getStatus());
        map.put("detail", problem.getDetail());
        if (problem.getInstance() != null) {
            map.put("instance", problem.getInstance().toString());
        }
        if (problem.getProperties() != null) {
            map.putAll(problem.getProperties());
        }
        return map;
    }
}
