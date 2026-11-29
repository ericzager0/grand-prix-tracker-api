package com.uade.grandprixtracker.shared.exception;

import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.not;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

// Verifica que ningún error deje llegar detalle interno al cliente y cumpla RFC 9457 (application/problem+json).
class GlobalExceptionHandlerTest {

    private static final String DETALLE_INTERNO =
            "ERROR: relation \"clientes\" does not exist; jdbc:postgresql://db.interna:6543/postgres";

    @RestController
    static class ControllerDePrueba {

        @GetMapping("/explota")
        String explota() {
            throw new IllegalStateException(DETALLE_INTERNO);
        }

        @GetMapping("/externo")
        String externo() {
            throw new ServicioExternoException("No se pudo conectar con https://microservicio.interno: " + DETALLE_INTERNO);
        }

        @GetMapping("/transicion-invalida")
        String transicionInvalida() {
            throw new InvalidStateTransitionException("Cancelada", "Pagada");
        }

        @GetMapping("/idempotencia-conflicto")
        String idempotenciaConflicto() {
            throw new IdempotencyConflictException("Payload distinto para misma Idempotency-Key");
        }

        @GetMapping("/precondicion-fallida")
        String precondicionFallida() {
            throw new PreconditionFailedException("ETag no coincide");
        }

        @GetMapping("/con-parametro")
        String conParametro(@RequestParam String requerido) {
            return requerido;
        }

        @PostMapping(value = "/json", consumes = MediaType.APPLICATION_JSON_VALUE)
        String json(@RequestBody String body) {
            return body;
        }
    }

    private MockMvc mockMvc;

    @BeforeEach
    void setUp() {
        mockMvc = MockMvcBuilders.standaloneSetup(new ControllerDePrueba())
                .setControllerAdvice(new GlobalExceptionHandler())
                .build();
    }

    @Test
    void errorInesperado_devuelve500SinDetalleInterno() throws Exception {
        mockMvc.perform(get("/explota"))
                .andExpect(status().isInternalServerError())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(500))
                .andExpect(jsonPath("$.title").value("Error interno"))
                .andExpect(jsonPath("$.detail").value(GlobalExceptionHandler.MENSAJE_ERROR_INTERNO))
                .andExpect(jsonPath("$.type").value("https://api.grandprixtracker.com/problems/internal-error"))
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(jsonPath("$.message").value(GlobalExceptionHandler.MENSAJE_ERROR_INTERNO))
                .andExpect(content().string(not(containsString("jdbc"))))
                .andExpect(content().string(not(containsString("clientes"))));
    }

    @Test
    void servicioExternoCaido_devuelve503ConMensajeGenerico() throws Exception {
        mockMvc.perform(get("/externo"))
                .andExpect(status().isServiceUnavailable())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(503))
                .andExpect(jsonPath("$.title").value("Servicio no disponible"))
                .andExpect(jsonPath("$.detail").value(GlobalExceptionHandler.MENSAJE_SERVICIO_EXTERNO))
                .andExpect(jsonPath("$.type").value("https://api.grandprixtracker.com/problems/service-unavailable"))
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(jsonPath("$.message").value(GlobalExceptionHandler.MENSAJE_SERVICIO_EXTERNO))
                .andExpect(content().string(not(containsString("microservicio.interno"))));
    }

    @Test
    void transicionInvalida_devuelve409ProblemJson() throws Exception {
        mockMvc.perform(get("/transicion-invalida"))
                .andExpect(status().isConflict())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(409))
                .andExpect(jsonPath("$.title").value("Transición de estado inválida"))
                .andExpect(jsonPath("$.type").value("https://api.grandprixtracker.com/problems/invalid-state-transition"))
                .andExpect(jsonPath("$.success").value(false))
                .andExpect(jsonPath("$.detail").value(containsString("Cancelada")));
    }

    @Test
    void conflictoIdempotencia_devuelve409ProblemJson() throws Exception {
        mockMvc.perform(get("/idempotencia-conflicto"))
                .andExpect(status().isConflict())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(409))
                .andExpect(jsonPath("$.title").value("Conflicto de idempotencia"))
                .andExpect(jsonPath("$.type").value("https://api.grandprixtracker.com/problems/idempotency-conflict"))
                .andExpect(jsonPath("$.success").value(false));
    }

    @Test
    void precondicionFallida_devuelve412ProblemJson() throws Exception {
        mockMvc.perform(get("/precondicion-fallida"))
                .andExpect(status().isPreconditionFailed())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(412))
                .andExpect(jsonPath("$.title").value("Precondición fallida"))
                .andExpect(jsonPath("$.type").value("https://api.grandprixtracker.com/problems/precondition-failed"))
                .andExpect(jsonPath("$.success").value(false));
    }

    @Test
    void parametroFaltante_devuelve400YNo500() throws Exception {
        mockMvc.perform(get("/con-parametro"))
                .andExpect(status().isBadRequest())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(400))
                .andExpect(jsonPath("$.success").value(false));
    }

    @Test
    void contentTypeNoSoportado_devuelve415YNo500() throws Exception {
        mockMvc.perform(post("/json").contentType(MediaType.TEXT_PLAIN).content("hola"))
                .andExpect(status().isUnsupportedMediaType())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(415))
                .andExpect(jsonPath("$.success").value(false));
    }

    @Test
    void metodoNoPermitido_devuelve405() throws Exception {
        mockMvc.perform(post("/explota"))
                .andExpect(status().isMethodNotAllowed())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(405))
                .andExpect(jsonPath("$.success").value(false));
    }
}
