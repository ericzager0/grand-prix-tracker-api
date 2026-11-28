package com.uade.grandprixtracker.event.soap;

import static org.assertj.core.api.Assertions.assertThat;

import com.uade.grandprixtracker.event.dto.CircuitoResponseDto;
import com.uade.grandprixtracker.event.dto.CiudadResponseDto;
import com.uade.grandprixtracker.event.dto.EventoF1ResponseDto;
import com.uade.grandprixtracker.event.dto.PaisResponseDto;
import com.uade.grandprixtracker.event.soap.dto.EventoSoapDto;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.UUID;
import org.junit.jupiter.api.Test;

class EventSoapMapperTest {

    private final EventSoapMapper mapper = new EventSoapMapper();

    @Test
    void toSoapDto_NullInput_RetornaNull() {
        assertThat(mapper.toSoapDto(null)).isNull();
    }

    @Test
    void toSoapDto_CamposOpcionalesNulos_MapeaSinErrores() {
        EventoF1ResponseDto sinCircuito = new EventoF1ResponseDto(null, null, null, null, "Proximo", null);
        EventoSoapDto result1 = mapper.toSoapDto(sinCircuito);
        assertThat(result1.getIdEvento()).isNull();
        assertThat(result1.getTemporada()).isZero();
        assertThat(result1.getCircuito()).isNull();

        CircuitoResponseDto circuitoSinCiudad = new CircuitoResponseDto(
                null, "Monza", null, null, null, null, null, null, null, null, null, null);
        EventoSoapDto result2 = mapper.toSoapDto(
                new EventoF1ResponseDto(UUID.randomUUID(), 2026, LocalDate.of(2026, 9, 4), LocalDate.of(2026, 9, 6), "Proximo", circuitoSinCiudad));
        assertThat(result2.getCircuito().getIdCircuito()).isNull();
        assertThat(result2.getCircuito().getLongitudKm()).isNull();
        assertThat(result2.getCircuito().getCiudad()).isNull();

        CiudadResponseDto ciudadSinPais = new CiudadResponseDto(null, "Monza", null);
        CircuitoResponseDto circuitoConCiudadSinPais = new CircuitoResponseDto(
                UUID.randomUUID(), "Monza", new BigDecimal("5.793"), 11, 53, null, ciudadSinPais, null, null, null, null, null);
        EventoSoapDto result3 = mapper.toSoapDto(
                new EventoF1ResponseDto(UUID.randomUUID(), 2026, LocalDate.of(2026, 9, 4), LocalDate.of(2026, 9, 6), "Proximo", circuitoConCiudadSinPais));
        assertThat(result3.getCircuito().getCiudad().getIdCiudad()).isNull();
        assertThat(result3.getCircuito().getCiudad().getPais()).isNull();

        PaisResponseDto paisSinId = new PaisResponseDto(null, "Italia", "IT", "europe");
        CiudadResponseDto ciudadConPais = new CiudadResponseDto(UUID.randomUUID(), "Monza", paisSinId);
        CircuitoResponseDto circuitoCompleto = new CircuitoResponseDto(
                UUID.randomUUID(), "Monza", new BigDecimal("5.793"), 11, 53, "map.svg", ciudadConPais, "1:21", "355", "Hamilton", "circ.svg", "110000");
        EventoSoapDto result4 = mapper.toSoapDto(
                new EventoF1ResponseDto(UUID.randomUUID(), 2026, LocalDate.of(2026, 9, 4), LocalDate.of(2026, 9, 6), "Proximo", circuitoCompleto));
        assertThat(result4.getCircuito().getCiudad().getPais().getIdPais()).isNull();
        assertThat(result4.getCircuito().getCiudad().getPais().getNombre()).isEqualTo("Italia");
    }
}
