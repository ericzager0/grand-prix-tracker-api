package com.uade.grandprixtracker.auth.controller;

import com.uade.grandprixtracker.shared.response.ApiResponse;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * Endpoint administrativo protegido por rol ADMIN (prevención BFLA).
 */
@RestController
@RequestMapping("/admin")
public class AdminController {

    @GetMapping("/status")
    public ResponseEntity<ApiResponse<AdminStatusDto>> status() {
        return ResponseEntity.ok(
                ApiResponse.success("Estado administrativo obtenido correctamente", new AdminStatusDto("UP", "ADMIN")));
    }

    public record AdminStatusDto(String status, String role) {}
}
