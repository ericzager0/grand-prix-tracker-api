package com.uade.grandprixtracker;

import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.context.ApplicationContext;

// Levanta el contexto sin conexión a la base: valida mapeos JPA y consultas @Query de los repositorios.
@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:postgresql://localhost:1/sin-base",
        "spring.datasource.password=sin-base",
        "spring.jpa.database-platform=org.hibernate.dialect.PostgreSQLDialect",
        "spring.jpa.properties.hibernate.boot.allow_jdbc_metadata_access=false"
})
class GrandPrixTrackerApplicationContextTest {

    @Autowired
    private ApplicationContext applicationContext;

    @Test
    void contextLoads() {
        assertNotNull(applicationContext);
        assertTrue(applicationContext.containsBean("checkoutFacade"));
        assertTrue(applicationContext.containsBean("notificationService"));
    }
}
