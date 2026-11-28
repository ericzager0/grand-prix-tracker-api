package com.uade.grandprixtracker.booking.repository;

import static org.assertj.core.api.Assertions.assertThat;

import com.uade.grandprixtracker.booking.model.Reserva;
import com.uade.grandprixtracker.event.model.Circuito;
import com.uade.grandprixtracker.event.model.Ciudad;
import com.uade.grandprixtracker.event.model.EventoF1;
import com.uade.grandprixtracker.event.model.Pais;
import com.uade.grandprixtracker.ticket.model.EntradaGrada;
import com.uade.grandprixtracker.ticket.repository.EntradaGradaRepository;
import com.uade.grandprixtracker.user.model.Cliente;
import jakarta.persistence.EntityManager;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.time.ZoneOffset;
import java.util.Optional;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.data.jpa.test.autoconfigure.DataJpaTest;
import org.springframework.boot.jdbc.test.autoconfigure.AutoConfigureTestDatabase;
import org.springframework.test.context.DynamicPropertyRegistry;
import org.springframework.test.context.DynamicPropertySource;
import org.testcontainers.containers.PostgreSQLContainer;
import org.testcontainers.junit.jupiter.Container;
import org.testcontainers.junit.jupiter.Testcontainers;

@DataJpaTest
@AutoConfigureTestDatabase(replace = AutoConfigureTestDatabase.Replace.NONE)
@Testcontainers(disabledWithoutDocker = true)
class BookingPersistenceIT {

    @Container
    static final PostgreSQLContainer<?> POSTGRES = new PostgreSQLContainer<>("postgres:17-alpine")
            .withDatabaseName("grandprixtracker_it")
            .withUsername("test")
            .withPassword("test");

    @DynamicPropertySource
    static void registerProperties(DynamicPropertyRegistry registry) {
        registry.add("spring.datasource.url", POSTGRES::getJdbcUrl);
        registry.add("spring.datasource.username", POSTGRES::getUsername);
        registry.add("spring.datasource.password", POSTGRES::getPassword);
        registry.add("spring.jpa.hibernate.ddl-auto", () -> "create-drop");
    }

    @Autowired
    private EntityManager entityManager;

    @Autowired
    private EntradaGradaRepository entradaGradaRepository;

    @Autowired
    private ReservaRepository reservaRepository;

    private EventoF1 persistMinimalEventHierarchy(String codigoIso) {
        OffsetDateTime now = OffsetDateTime.now(ZoneOffset.UTC);

        Pais pais = new Pais(null, "Italia", codigoIso, "europe", now);
        entityManager.persist(pais);

        Ciudad ciudad = new Ciudad(null, "Monza", pais, now);
        entityManager.persist(ciudad);

        Circuito circuito = new Circuito(
                null, "Autodromo Nazionale Monza", new BigDecimal("5.793"), 11, 53, null, ciudad, now);
        entityManager.persist(circuito);

        EventoF1 evento = new EventoF1(
                null, 2026, LocalDate.of(2026, 9, 4), LocalDate.of(2026, 9, 6), "Proximo", circuito, now);
        entityManager.persist(evento);

        entityManager.flush();
        return evento;
    }

    @Test
    void descontarStock_EnPostgresReal_DescuentaAtomicoYEvitaStockNegativo() {
        EventoF1 evento = persistMinimalEventHierarchy("IT");
        UUID idEntrada = UUID.randomUUID();
        EntradaGrada entrada = new EntradaGrada(
                idEntrada, evento.getIdEvento(), "Tribuna Centrale", new BigDecimal("350.00"), 10, "Asiento Numerado");
        entradaGradaRepository.saveAndFlush(entrada);

        int updatedOk = entradaGradaRepository.descontarStock(idEntrada, 4);
        entityManager.flush();
        entityManager.clear();

        assertThat(updatedOk).isEqualTo(1);
        assertThat(entradaGradaRepository.findById(idEntrada))
                .isPresent()
                .get()
                .extracting(EntradaGrada::getStockDisponible)
                .isEqualTo(6);

        int updatedFail = entradaGradaRepository.descontarStock(idEntrada, 7);
        entityManager.flush();
        entityManager.clear();

        assertThat(updatedFail).isZero();
        assertThat(entradaGradaRepository.findById(idEntrada))
                .isPresent()
                .get()
                .extracting(EntradaGrada::getStockDisponible)
                .isEqualTo(6);
    }

    @Test
    void findByIdAndClienteConEvento_EnPostgresReal_AislaReservasPorCliente() {
        EventoF1 evento = persistMinimalEventHierarchy("MC");
        UUID idClienteA = UUID.randomUUID();
        UUID idClienteB = UUID.randomUUID();

        Cliente clienteA = new Cliente(idClienteA, "Ayrton", "Senna", "senna@test.local", "+55 11 1111-1111");
        Cliente clienteB = new Cliente(idClienteB, "Alain", "Prost", "prost@test.local", "+33 1 2222-2222");
        entityManager.persist(clienteA);
        entityManager.persist(clienteB);

        Reserva reservaA = new Reserva(
                clienteA, evento, null, "GP-IT-" + UUID.randomUUID().toString().substring(0, 8),
                Reserva.ESTADO_PAGADA, OffsetDateTime.now(ZoneOffset.UTC));
        reservaA.setTotalUsd(new BigDecimal("1200.00"));
        reservaRepository.saveAndFlush(reservaA);
        entityManager.clear();

        Optional<Reserva> consultaA = reservaRepository.findByIdAndClienteConEvento(reservaA.getIdReserva(), idClienteA);
        assertThat(consultaA).isPresent();
        assertThat(consultaA.get().getEvento().getCircuito().getNombre()).isEqualTo("Autodromo Nazionale Monza");
        assertThat(consultaA.get().getEvento().getCircuito().getCiudad().getNombre()).isEqualTo("Monza");
        assertThat(consultaA.get().getEvento().getCircuito().getCiudad().getPais().getCodigoIso()).isEqualTo("MC");

        Optional<Reserva> consultaB = reservaRepository.findByIdAndClienteConEvento(reservaA.getIdReserva(), idClienteB);
        assertThat(consultaB).isEmpty();
    }
}
