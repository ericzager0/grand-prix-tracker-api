package com.uade.grandprixtracker.contract;

import static org.assertj.core.api.Assertions.assertThat;

import java.nio.file.Files;
import java.nio.file.Path;
import javax.xml.XMLConstants;
import javax.xml.transform.stream.StreamSource;
import javax.xml.validation.Schema;
import javax.xml.validation.SchemaFactory;
import org.junit.jupiter.api.Test;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.json.JsonMapper;

class ApiContractTest {

    @Test
    void openApiSpec_ExisteYDeclaraVersionSeguridadYRutasClave() throws Exception {
        Path openApiPath = Path.of("docs", "openapi.yaml");
        assertThat(openApiPath).exists().isRegularFile();

        String content = Files.readString(openApiPath);
        assertThat(content)
                .contains("openapi: 3.0.3")
                .contains("bearerAuth:")
                .contains("/events:")
                .contains("/events/{id}:")
                .contains("/events/{id}/tickets:")
                .contains("/events/{id}/hotels:")
                .contains("/events/{id}/flights:")
                .contains("/bookings:")
                .contains("/bookings/{idReserva}:")
                .contains("/payment-methods:")
                .contains("/payment-methods/{id}:")
                .contains("/notifications:")
                .contains("/notifications/unread-count:")
                .contains("/notifications/{id}/read:")
                .contains("/notifications/read-all:")
                .contains("/users/profile:")
                .contains("ApiResponse:");
    }

    @Test
    void eventsXsd_CompilaEstrictamenteYDeclaraOperacionesSoap() throws Exception {
        Path xsdPath = Path.of("src", "main", "resources", "xsd", "events.xsd");
        assertThat(xsdPath).exists().isRegularFile();

        SchemaFactory schemaFactory = SchemaFactory.newInstance(XMLConstants.W3C_XML_SCHEMA_NS_URI);
        schemaFactory.setProperty(XMLConstants.ACCESS_EXTERNAL_DTD, "");
        schemaFactory.setProperty(XMLConstants.ACCESS_EXTERNAL_SCHEMA, "");
        Schema schema = schemaFactory.newSchema(new StreamSource(xsdPath.toFile()));
        assertThat(schema).isNotNull();

        String xsdContent = Files.readString(xsdPath);
        assertThat(xsdContent)
                .contains("getEventByIdRequest")
                .contains("getEventsByTemporadaRequest")
                .contains("getAllEventsRequest");
    }

    @Test
    void postmanCollection_EsJsonValidoConCasosDeExitoYError() throws Exception {
        Path postmanPath = Path.of("postman", "grand-prix-tracker-api.postman_collection.json");
        assertThat(postmanPath).exists().isRegularFile();

        JsonMapper mapper = JsonMapper.builder().build();
        JsonNode root = mapper.readTree(Files.readString(postmanPath));

        assertThat(root.path("info").path("schema").asString())
                .contains("v2.1.0/collection.json");
        assertThat(root.path("item").isArray()).isTrue();
        assertThat(root.path("item").size()).isGreaterThanOrEqualTo(5);

        String raw = Files.readString(postmanPath);
        assertThat(raw)
                .contains("200 OK")
                .contains("201 Created")
                .contains("400 Bad Request")
                .contains("401 Unauthorized")
                .contains("404 Not Found");
    }
}
