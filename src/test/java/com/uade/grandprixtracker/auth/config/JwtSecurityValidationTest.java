package com.uade.grandprixtracker.auth.config;

import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.nullValue;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.nimbusds.jose.JWSAlgorithm;
import com.nimbusds.jose.JWSHeader;
import com.nimbusds.jose.PlainHeader;
import com.nimbusds.jose.crypto.ECDSASigner;
import com.nimbusds.jose.jwk.Curve;
import com.nimbusds.jose.jwk.ECKey;
import com.nimbusds.jose.jwk.JWKSet;
import com.nimbusds.jose.jwk.source.ImmutableJWKSet;
import com.nimbusds.jose.proc.JWSVerificationKeySelector;
import com.nimbusds.jose.proc.SecurityContext;
import com.nimbusds.jwt.JWTClaimsSet;
import com.nimbusds.jwt.PlainJWT;
import com.nimbusds.jwt.SignedJWT;
import com.nimbusds.jwt.proc.DefaultJWTProcessor;
import com.uade.grandprixtracker.booking.controller.BookingController;
import com.uade.grandprixtracker.booking.service.CheckoutFacade;
import com.uade.grandprixtracker.booking.service.ReservaService;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.interfaces.ECPrivateKey;
import java.security.interfaces.ECPublicKey;
import java.security.spec.ECGenParameterSpec;
import java.time.Instant;
import java.util.Date;
import java.util.List;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.TestConfiguration;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Import;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.security.oauth2.core.DelegatingOAuth2TokenValidator;
import org.springframework.security.oauth2.core.OAuth2TokenValidator;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.security.oauth2.jwt.JwtClaimNames;
import org.springframework.security.oauth2.jwt.JwtClaimValidator;
import org.springframework.security.oauth2.jwt.JwtDecoder;
import org.springframework.security.oauth2.jwt.JwtValidators;
import org.springframework.security.oauth2.jwt.NimbusJwtDecoder;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;

// Valida criptográficamente JWTs reales firmados con ES256 (P-256) pasando por SecurityConfig y NimbusJwtDecoder.
@WebMvcTest(controllers = {BookingController.class})
@Import({SecurityConfig.class, JwtSecurityValidationTest.RealJwtDecoderTestConfig.class})
class JwtSecurityValidationTest {

    private static final String VALID_ISSUER = "https://auth.grandprixtracker.test/auth/v1";
    private static final String VALID_AUDIENCE = "authenticated";
    private static final KeyPair VALID_KEY_PAIR = generateEcP256KeyPair();
    private static final KeyPair ATTACKER_KEY_PAIR = generateEcP256KeyPair();

    @Autowired
    private MockMvc mockMvc;

    @MockitoBean
    private CheckoutFacade checkoutFacade;

    @MockitoBean
    private ReservaService reservaService;

    @TestConfiguration
    static class RealJwtDecoderTestConfig {

        @Bean
        JwtDecoder jwtDecoder() {
            ECPublicKey publicKey = (ECPublicKey) VALID_KEY_PAIR.getPublic();
            ECKey ecPublicJwk = new ECKey.Builder(Curve.P_256, publicKey).build();
            DefaultJWTProcessor<SecurityContext> jwtProcessor = new DefaultJWTProcessor<>();
            jwtProcessor.setJWSKeySelector(
                    new JWSVerificationKeySelector<>(JWSAlgorithm.ES256, new ImmutableJWKSet<>(new JWKSet(ecPublicJwk))));

            NimbusJwtDecoder decoder = new NimbusJwtDecoder(jwtProcessor);
            OAuth2TokenValidator<Jwt> withIssuer = JwtValidators.createDefaultWithIssuer(VALID_ISSUER);
            OAuth2TokenValidator<Jwt> withAudience = new JwtClaimValidator<List<String>>(
                    JwtClaimNames.AUD, aud -> aud != null && aud.contains(VALID_AUDIENCE));
            decoder.setJwtValidator(new DelegatingOAuth2TokenValidator<>(withIssuer, withAudience));
            return decoder;
        }
    }

    @Test
    void getBookings_TokenEs256Valido_Devuelve200() throws Exception {
        UUID idCliente = UUID.randomUUID();
        String token = signToken(
                VALID_KEY_PAIR,
                VALID_ISSUER,
                VALID_AUDIENCE,
                idCliente.toString(),
                Instant.now().plusSeconds(300));
        when(reservaService.listarPorCliente(idCliente)).thenReturn(List.of());

        mockMvc.perform(get("/bookings").header(HttpHeaders.AUTHORIZATION, "Bearer " + token))
                .andExpect(status().isOk())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_JSON))
                .andExpect(jsonPath("$.success").value(true));

        verify(reservaService).listarPorCliente(idCliente);
    }

    @Test
    void getBookings_TokenVencido_Devuelve401() throws Exception {
        String expiredToken = signToken(
                VALID_KEY_PAIR,
                VALID_ISSUER,
                VALID_AUDIENCE,
                UUID.randomUUID().toString(),
                Instant.now().minusSeconds(120));

        mockMvc.perform(get("/bookings").header(HttpHeaders.AUTHORIZATION, "Bearer " + expiredToken))
                .andExpect(status().isUnauthorized())
                .andExpect(header().string(HttpHeaders.WWW_AUTHENTICATE, containsString("invalid_token")))
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(401))
                .andExpect(jsonPath("$.success").value(false));

        verifyNoInteractions(reservaService);
    }

    @Test
    void getBookings_TokenConFirmaAlterada_Devuelve401() throws Exception {
        String forgedToken = signToken(
                ATTACKER_KEY_PAIR,
                VALID_ISSUER,
                VALID_AUDIENCE,
                UUID.randomUUID().toString(),
                Instant.now().plusSeconds(300));

        mockMvc.perform(get("/bookings").header(HttpHeaders.AUTHORIZATION, "Bearer " + forgedToken))
                .andExpect(status().isUnauthorized())
                .andExpect(header().string(HttpHeaders.WWW_AUTHENTICATE, containsString("invalid_token")))
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(401))
                .andExpect(jsonPath("$.success").value(false));

        verifyNoInteractions(reservaService);
    }

    @Test
    void getBookings_TokenConAlgoritmoNone_Devuelve401() throws Exception {
        JWTClaimsSet claims = new JWTClaimsSet.Builder()
                .issuer(VALID_ISSUER)
                .audience(VALID_AUDIENCE)
                .subject(UUID.randomUUID().toString())
                .issueTime(Date.from(Instant.now()))
                .expirationTime(Date.from(Instant.now().plusSeconds(300)))
                .build();
        String unsignedToken = new PlainJWT(new PlainHeader(), claims).serialize();

        mockMvc.perform(get("/bookings").header(HttpHeaders.AUTHORIZATION, "Bearer " + unsignedToken))
                .andExpect(status().isUnauthorized())
                .andExpect(header().string(HttpHeaders.WWW_AUTHENTICATE, containsString("invalid_token")))
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(401))
                .andExpect(jsonPath("$.success").value(false));

        verifyNoInteractions(reservaService);
    }

    @Test
    void getBookings_TokenDeOtroEmisor_Devuelve401() throws Exception {
        String wrongIssuerToken = signToken(
                VALID_KEY_PAIR,
                "https://otro-emisor.malicioso.test/auth/v1",
                VALID_AUDIENCE,
                UUID.randomUUID().toString(),
                Instant.now().plusSeconds(300));

        mockMvc.perform(get("/bookings").header(HttpHeaders.AUTHORIZATION, "Bearer " + wrongIssuerToken))
                .andExpect(status().isUnauthorized())
                .andExpect(header().string(HttpHeaders.WWW_AUTHENTICATE, containsString("invalid_token")))
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.status").value(401))
                .andExpect(jsonPath("$.success").value(false));

        verifyNoInteractions(reservaService);
    }

    private static String signToken(
            KeyPair keyPair, String issuer, String audience, String subject, Instant expiration) throws Exception {
        JWTClaimsSet claims = new JWTClaimsSet.Builder()
                .issuer(issuer)
                .audience(audience)
                .subject(subject)
                .issueTime(Date.from(Instant.now().minusSeconds(60)))
                .expirationTime(Date.from(expiration))
                .build();
        SignedJWT signedJwt = new SignedJWT(new JWSHeader.Builder(JWSAlgorithm.ES256).build(), claims);
        signedJwt.sign(new ECDSASigner((ECPrivateKey) keyPair.getPrivate()));
        return signedJwt.serialize();
    }

    private static KeyPair generateEcP256KeyPair() {
        try {
            KeyPairGenerator generator = KeyPairGenerator.getInstance("EC");
            generator.initialize(new ECGenParameterSpec("secp256r1"));
            return generator.generateKeyPair();
        } catch (Exception ex) {
            throw new IllegalStateException("No se pudo generar el par de claves EC P-256 para los tests", ex);
        }
    }
}
