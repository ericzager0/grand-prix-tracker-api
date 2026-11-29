package com.uade.grandprixtracker.auth.handler;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import org.junit.jupiter.api.Test;
import org.springframework.http.MediaType;
import org.springframework.mock.web.MockHttpServletRequest;
import org.springframework.mock.web.MockHttpServletResponse;
import org.springframework.security.access.AccessDeniedException;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.json.JsonMapper;

class ApiAccessDeniedHandlerTest {

    private final JsonMapper jsonMapper = JsonMapper.builder().build();

    @Test
    void handle_Devuelve403ConProblemDetail() throws Exception {
        MockHttpServletResponse response = new MockHttpServletResponse();

        new ApiAccessDeniedHandler(jsonMapper)
                .handle(new MockHttpServletRequest(), response, new AccessDeniedException("denegado"));

        assertEquals(403, response.getStatus());
        assertTrue(response.getContentType().startsWith(MediaType.APPLICATION_PROBLEM_JSON_VALUE));
        JsonNode body = jsonMapper.readTree(response.getContentAsString());
        assertEquals(403, body.get("status").asInt());
        assertEquals("Acceso denegado", body.get("title").asString());
        assertEquals(ApiAccessDeniedHandler.MENSAJE, body.get("detail").asString());
        assertEquals(false, body.get("success").asBoolean());
        assertEquals(ApiAccessDeniedHandler.MENSAJE, body.get("message").asString());
    }
}
