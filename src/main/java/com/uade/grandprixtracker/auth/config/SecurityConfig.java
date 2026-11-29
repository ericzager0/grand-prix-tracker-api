package com.uade.grandprixtracker.auth.config;

import com.uade.grandprixtracker.auth.filter.RateLimitFilter;
import com.uade.grandprixtracker.auth.handler.ApiAccessDeniedHandler;
import com.uade.grandprixtracker.auth.handler.ApiAuthenticationEntryPoint;
import java.time.Clock;
import java.util.Collection;
import java.util.LinkedHashSet;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpMethod;
import org.springframework.security.config.Customizer;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.security.oauth2.server.resource.authentication.JwtAuthenticationConverter;
import org.springframework.security.oauth2.server.resource.web.BearerTokenResolver;
import org.springframework.security.oauth2.server.resource.web.DefaultBearerTokenResolver;
import org.springframework.security.oauth2.server.resource.web.authentication.BearerTokenAuthenticationFilter;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.header.writers.ReferrerPolicyHeaderWriter.ReferrerPolicy;
import org.springframework.security.web.servlet.util.matcher.PathPatternRequestMatcher;
import org.springframework.security.web.util.matcher.OrRequestMatcher;
import org.springframework.security.web.util.matcher.RequestMatcher;
import tools.jackson.databind.json.JsonMapper;

// La identidad sale del JWT de Supabase Auth (claim "sub" = clientes.id_cliente).
// El decoder lo arma Spring Boot con las propiedades spring.security.oauth2.resourceserver.jwt.*.
@Configuration
public class SecurityConfig {

    private static final PathPatternRequestMatcher.Builder PATH = PathPatternRequestMatcher.withDefaults();

    static final String CSP = "default-src 'none'; frame-ancestors 'none'; base-uri 'none'; form-action 'none'";

    // Endpoints que no dependen del cliente. Todo lo demás (/bookings/**, /payment-methods/**,
    // /notifications/**, /users/**, /admin/**) requiere token.
    private static final RequestMatcher PUBLICOS = new OrRequestMatcher(
            PATH.matcher(HttpMethod.OPTIONS, "/**"),   // preflight de CORS
            PATH.matcher(HttpMethod.GET, "/events/**"), // incluye /events/{id}/hotels, /tickets y /flights
            PATH.matcher("/ws/**"),                     // SOAP
            PATH.matcher("/error"));

    @Bean
    public SecurityFilterChain securityFilterChain(
            HttpSecurity http,
            JsonMapper jsonMapper,
            ObjectProvider<Clock> clockProvider,
            @Value("${app.security.rate-limit.enabled:true}") boolean rateLimitEnabled,
            @Value("${app.security.rate-limit.max-requests:60}") int rateLimitMaxRequests,
            @Value("${app.security.rate-limit.window-seconds:60}") long rateLimitWindowSeconds) throws Exception {
        ApiAuthenticationEntryPoint entryPoint = new ApiAuthenticationEntryPoint(jsonMapper);
        ApiAccessDeniedHandler accessDeniedHandler = new ApiAccessDeniedHandler(jsonMapper);
        RateLimitFilter rateLimitFilter = new RateLimitFilter(
                rateLimitEnabled,
                rateLimitMaxRequests,
                rateLimitWindowSeconds,
                clockProvider.getIfAvailable(Clock::systemUTC),
                jsonMapper);

        http
                // Sin cookies ni sesión: el token viaja en cada request, así que CSRF no aplica.
                .csrf(AbstractHttpConfigurer::disable)
                .sessionManagement(session -> session.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
                // Toma los mappings de CorsConfig (Spring MVC).
                .cors(Customizer.withDefaults())
                // Spring ya pone X-Content-Type-Options, X-Frame-Options, Cache-Control y HSTS (sobre HTTPS).
                // Se suman CSP y Referrer-Policy: la API solo devuelve JSON/XML, así que no necesita cargar
                // nada ni ser embebida en otro sitio.
                .headers(headers -> headers
                        .contentSecurityPolicy(csp -> csp.policyDirectives(CSP))
                        .referrerPolicy(referrer -> referrer.policy(ReferrerPolicy.NO_REFERRER)))
                .addFilterBefore(rateLimitFilter, BearerTokenAuthenticationFilter.class)
                .authorizeHttpRequests(auth -> auth
                        .requestMatchers(PUBLICOS).permitAll()
                        .requestMatchers("/admin/**").hasRole("ADMIN")
                        .anyRequest().authenticated())
                .oauth2ResourceServer(oauth2 -> oauth2
                        .jwt(jwt -> jwt.jwtAuthenticationConverter(jwtAuthenticationConverter()))
                        .bearerTokenResolver(bearerTokenResolver())
                        .authenticationEntryPoint(entryPoint)
                        .accessDeniedHandler(accessDeniedHandler))
                .exceptionHandling(exceptions -> exceptions
                        .authenticationEntryPoint(entryPoint)
                        .accessDeniedHandler(accessDeniedHandler));

        return http.build();
    }

    /**
     * Extrae roles de autorización desde claims controlados por el servidor (app_metadata.role,
     * app_metadata.roles, roles). Nunca lee user_metadata (modificable por el usuario) ni el claim
     * raíz "role" de Supabase ("authenticated").
     */
    static JwtAuthenticationConverter jwtAuthenticationConverter() {
        JwtAuthenticationConverter converter = new JwtAuthenticationConverter();
        converter.setJwtGrantedAuthoritiesConverter(SecurityConfig::extractAuthorities);
        return converter;
    }

    private static Collection<GrantedAuthority> extractAuthorities(Jwt jwt) {
        Set<GrantedAuthority> authorities = new LinkedHashSet<>();

        Object appMetadataObj = jwt.getClaim("app_metadata");
        if (appMetadataObj instanceof Map<?, ?> appMetadata) {
            addRoleValue(authorities, appMetadata.get("role"));
            addRoleValue(authorities, appMetadata.get("roles"));
        }

        addRoleValue(authorities, jwt.getClaim("roles"));

        return authorities;
    }

    private static void addRoleValue(Set<GrantedAuthority> authorities, Object value) {
        if (value instanceof String roleStr) {
            addSingleRole(authorities, roleStr);
        } else if (value instanceof Collection<?> collection) {
            for (Object item : collection) {
                if (item instanceof String roleStr) {
                    addSingleRole(authorities, roleStr);
                }
            }
        }
    }

    private static void addSingleRole(Set<GrantedAuthority> authorities, String rawRole) {
        if (rawRole == null || rawRole.isBlank()) {
            return;
        }
        String normalized = rawRole.trim().toUpperCase(Locale.ROOT);
        if (!normalized.startsWith("ROLE_")) {
            normalized = "ROLE_" + normalized;
        }
        authorities.add(new SimpleGrantedAuthority(normalized));
    }

    // El front manda el token en todas las requests. En los endpoints públicos se ignora, para que un token
    // vencido no les devuelva 401 (Spring valida cualquier Bearer que encuentre, aunque la ruta sea pública).
    private static BearerTokenResolver bearerTokenResolver() {
        DefaultBearerTokenResolver resolver = new DefaultBearerTokenResolver();
        return request -> PUBLICOS.matches(request) ? null : resolver.resolve(request);
    }
}
