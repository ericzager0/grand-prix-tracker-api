package com.uade.grandprixtracker.user.controller;

import com.uade.grandprixtracker.shared.exception.PreconditionFailedException;
import com.uade.grandprixtracker.shared.http.ETagUtil;
import com.uade.grandprixtracker.shared.response.ApiResponse;
import com.uade.grandprixtracker.user.dto.UpdateUserProfileRequestDto;
import com.uade.grandprixtracker.user.dto.UserProfileResponseDto;
import com.uade.grandprixtracker.user.handler.UserHandler;
import jakarta.validation.Valid;
import org.springframework.http.HttpHeaders;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class UserController {

    private final UserHandler userHandler;

    public UserController(UserHandler userHandler) {
        this.userHandler = userHandler;
    }

    @PutMapping({"/users/profile", "/profile"})
    public ResponseEntity<ApiResponse<UserProfileResponseDto>> updateProfile(
            @AuthenticationPrincipal Jwt jwt,
            @RequestHeader(value = HttpHeaders.IF_MATCH, required = false) String ifMatch,
            @Valid @RequestBody UpdateUserProfileRequestDto request) {
        if (ifMatch != null && !ifMatch.isBlank()) {
            UserProfileResponseDto current = userHandler.handleGetProfile(jwt);
            String currentEtag = ETagUtil.forUserProfile(current);
            if (!ETagUtil.matches(ifMatch, currentEtag)) {
                throw new PreconditionFailedException("El perfil fue modificado por otra operación (ETag no coincide)");
            }
        }
        UserProfileResponseDto response = userHandler.handleUpdateProfile(jwt, request);
        return ResponseEntity.ok()
                .eTag(ETagUtil.forUserProfile(response))
                .body(ApiResponse.success("Perfil actualizado correctamente", response));
    }

    @GetMapping({"/users/profile", "/profile"})
    public ResponseEntity<ApiResponse<UserProfileResponseDto>> getProfile(
            @AuthenticationPrincipal Jwt jwt) {
        UserProfileResponseDto response = userHandler.handleGetProfile(jwt);
        return ResponseEntity.ok()
                .eTag(ETagUtil.forUserProfile(response))
                .body(ApiResponse.success("Perfil obtenido correctamente", response));
    }
}
