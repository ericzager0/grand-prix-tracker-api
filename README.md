# Grand Prix Tracker — Backend

API REST desarrollada con **Spring Boot** y **Java**, organizada bajo una arquitectura de **componentes por feature** (Package by Feature).

---

## Punto de entrada

```
src/main/java/com/uade/grandprixtracker/GrandPrixTrackerApplication.java
```

Esta clase contiene el método `main` y la anotación `@SpringBootApplication`, que arranca toda la aplicación. Es el único punto de entrada del sistema.

```java
@SpringBootApplication
public class GrandPrixTrackerApplication {
    public static void main(String[] args) {
        SpringApplication.run(GrandPrixTrackerApplication.class, args);
    }
}
```

---

## Estructura del proyecto

```
src/
└── main/
    ├── java/
    │   └── com/uade/grandprixtracker/
    │       │
    │       ├── GrandPrixTrackerApplication.java   ← Punto de entrada
    │       │
    │       ├── event/                             ← Calendario: eventos, circuitos, ciudades, países
    │       ├── ticket/                            ← Entradas (tribunas) de cada evento
    │       ├── hotel/                             ← Hoteles y habitaciones
    │       ├── flight/                            ← Vuelos
    │       ├── payment/                           ← Métodos de pago y cobro (simulado)
    │       ├── booking/                           ← Checkout: CheckoutFacade + reservas
    │       ├── notification/                      ← Notificaciones in-app y envío de emails de confirmación
    │       ├── user/                              ← Clientes
    │       ├── auth/                              ← Seguridad: valida el JWT de Supabase Auth (SecurityConfig + respuestas 401/403)
    │       │
    │       ├── config/                            ← Configuración global (CORS, Clock, SOAP)
    │       └── shared/                            ← Excepciones y respuesta estándar de la API
    │
    └── resources/
        ├── application.properties                 ← Configuración de la app
        └── db/
            ├── auth_clientes_trigger.sql          ← Trigger que crea el cliente al registrarse (ya aplicado en Supabase)
            ├── indexes.sql                        ← Índices (ya aplicados en Supabase)
            ├── reservas_id_evento.sql             ← Columna reservas.id_evento + backfill
            └── seed.sql                           ← Datos de prueba (ya aplicados en Supabase)
```

Cada feature sigue la estructura `controller/`, `service/`, `repository/`, `model/` y `dto/` descripta abajo, con solo las carpetas que necesita.

---

## Levantar todo el sistema (un solo comando)

Levanta el sistema completo en la máquina local: base de datos, backend, frontend y un mock del microservicio de ticketing. No hace falta ninguna contraseña ni configuración previa.

### Requisitos

- **Docker** con **Docker Compose 2.23 o más nuevo** (`docker compose version`).
- Conexión a internet: el primer build descarga imágenes y dependencias, y el login usa Supabase Auth.
- Los puertos `3000`, `8080`, `8089` y `5432` libres.

### Comando

```bash
git clone https://github.com/ericzager0/grand-prix-tracker-api.git
cd grand-prix-tracker-api
docker compose up --build
```

La primera vez tarda varios minutos (compila el backend y el frontend). Está listo cuando el log muestra `Started GrandPrixTrackerApplication` (backend) y `Ready` (frontend).

| Servicio | URL |
|---|---|
| Frontend | http://localhost:3000 (usar `localhost`, no `127.0.0.1`: CORS solo admite `localhost`) |
| API REST | http://localhost:8080 (por ejemplo, `GET /events`) |
| SOAP (WSDL) | http://localhost:8080/ws/events.wsdl |
| Mock de ticketing (WireMock) | http://localhost:8089 |
| Postgres | `localhost:5432`, base `grandprixtracker`, usuario `postgres`, contraseña `password` (solo local) |

Para apagar: `Ctrl+C`, o `docker compose down` si se levantó con `-d`.

### Usuario de demo

Iniciar sesión en el frontend con `demo@grandprixtracker.test`. **La contraseña no está en el repo**: se entrega aparte, junto con la documentación del TP.

El usuario existe en Supabase Auth y en la base local con el mismo id, y tiene una tarjeta guardada terminada en **4242**. Un usuario registrado desde el frontend local no tiene su fila en la base local, así que sus pantallas de perfil y reservas responden 404.

Para probar una compra completa (entrada + hotel + vuelo), elegir un evento que no haya terminado y que tenga entradas y vuelos en los datos de prueba: hoy, **Abu Dabi (Yas Marina)**.

### Qué es real y qué es simulado

| Componente | En este entorno |
|---|---|
| Base de datos | **Local**, separada de Supabase. Esquema y catálogo exportados de Supabase ([`docker/db/`](./docker/db/)) más [`seed.sql`](./src/main/resources/db/seed.sql). Lo que se compre acá no afecta a producción. |
| Login (Supabase Auth) | **Real**: el frontend inicia sesión contra Supabase y el backend valida el JWT con sus claves públicas. |
| Microservicio de ticketing | **Mock** (WireMock): responde 200 con un código `MOCK-...`, salvo el Paddock Club de Las Vegas (`55555555-0000-4000-8000-000000000021`), que responde 409 por falta de stock. Así una compra local no descuenta stock en el sistema SOAP real. |
| Emails de confirmación | **No se envían** (Brevo no está configurado). La compra funciona igual. |
| Frontend | Se construye desde el repo [`grand-prix-tracker-web`](https://github.com/ericzager0/grand-prix-tracker-web) (rama `main`), sin modificarlo. |

### Empezar de cero

Los scripts de [`docker/db/`](./docker/db/) cargan la base solo la primera vez, con el volumen vacío. Para borrar la base local y volver a cargarla (por ejemplo, después de cambiar un `.sql`):

```bash
docker compose down -v
docker compose up --build
```

### Problemas frecuentes

| Síntoma | Solución |
|---|---|
| `permission denied while trying to connect to the docker API` | El usuario no está en el grupo `docker`: `sudo usermod -aG docker $USER` y cerrar sesión y volver a entrar (o `newgrp docker` en la terminal actual). |
| Error en `configs` al levantar | Docker Compose es anterior a 2.23: actualizar Docker. |
| `port is already allocated` | Otro proceso usa uno de los puertos: detenerlo (por ejemplo, otra Postgres local o el backend corriendo con Maven). |
| Postgres no puede leer los `.sql` (`Permission denied`) en Linux con SELinux | Cambiar `:ro` por `:ro,z` en los volúmenes de `postgres` en `docker-compose.yml`. |
| Perfil o reservas responden 404 "Cliente no encontrado" | Se inició sesión con un usuario que no es el de demo. |

---

## Correr en local (desarrollo)

La app se conecta a la base de Supabase configurada en `application.properties`. Queda en `http://localhost:8080`.

La contraseña de la base **no está en el repo**: hay que pasarla por la variable de entorno `SPRING_DATASOURCE_PASSWORD` (pedirla al equipo; nunca commitearla). Sin esa variable la app no arranca. Los tests no la necesitan.

```bash
export SPRING_DATASOURCE_PASSWORD='<contraseña de la base>'
./mvnw spring-boot:run
./mvnw test
```

Para trabajar sin Supabase se puede usar el perfil `local`, que apunta al Postgres de `docker-compose.yml` y no requiere la variable. Se levantan solo la base y el mock (el backend corre con Maven, así que el servicio `backend` del compose no tiene que estar levantado: usaría el mismo puerto 8080):

```bash
docker compose up -d postgres ticketing-mock
export TICKETING_MICROSERVICE_URL=http://localhost:8089/api/microservicios/tickets/reservar
./mvnw spring-boot:run -Dspring-boot.run.profiles=local
```

Sin `TICKETING_MICROSERVICE_URL`, el backend llama al microservicio de ticketing real y las compras descuentan stock en el sistema SOAP compartido.

El proyecto apunta a **Java 25**. Con JDK 21 se puede compilar y testear igual, pasando `-Dmaven.compiler.release=21`:

```bash
./mvnw spring-boot:run -Dmaven.compiler.release=21
./mvnw test -Dmaven.compiler.release=21
```

Si el IDE compiló antes con Java 25, Maven con JDK 21 falla con `class file version 69.0`. Se resuelve borrando `target/` (o con `./mvnw clean`).

---

## Arquitectura por feature

Cada feature agrupa **todo lo relacionado a esa funcionalidad** en una sola carpeta, en lugar de separar por capas técnicas. Esto hace que el código sea más fácil de navegar, mantener y escalar.

### Carpetas dentro de cada feature

| Carpeta | Responsabilidad |
|---|---|
| `controller/` | Define los endpoints REST. Recibe las requests HTTP y delega al service. |
| `service/` | Contiene la lógica de negocio. Es el núcleo de cada feature. |
| `repository/` | Interface que accede a la base de datos. Spring Data JPA genera las queries automáticamente. |
| `model/` | Clases que representan las tablas de la base de datos (entidades JPA anotadas con `@Entity`). |
| `dto/` | Objetos que entran y salen de la API. Separan la entidad interna de lo que se expone al cliente. |

### Ejemplo: feature `user`

```
user/
├── controller/
│   └── UserController.java       → @RestController, define GET /users, POST /users, etc.
├── service/
│   └── UserService.java          → lógica: crear usuario, validar datos, etc.
├── repository/
│   └── UserRepository.java       → interface JpaRepository<User, Long>
├── model/
│   └── User.java                 → @Entity, representa la tabla "users" en la BD
└── dto/
    ├── UserRequestDto.java        → datos que llegan del cliente al crear/editar
    └── UserResponseDto.java       → datos que se devuelven al cliente
```

---

## Carpetas globales

### `config/`

Configuración transversal a toda la aplicación. No pertenece a ninguna feature en particular.

```
config/
├── CorsConfig.java               → configuración de CORS
├── ClockConfig.java              → reloj inyectable (UTC)
└── SoapWebServiceConfig.java     → servicio SOAP en /ws
```

### `auth/`

Autenticación con **Supabase Auth**. El login y el registro los hace el front contra Supabase; el backend solo valida el token que llega en `Authorization: Bearer <token>` (Spring Security como OAuth2 Resource Server) y toma el cliente del claim `sub`.

```
auth/
├── config/
│   └── SecurityConfig.java              → qué rutas son públicas y cuáles exigen token; API stateless, sin CSRF
└── handler/
    ├── ApiAuthenticationEntryPoint.java → 401 con el envoltorio ApiResponse
    └── ApiAccessDeniedHandler.java      → 403 con el envoltorio ApiResponse
```

La verificación del token se configura en `application.properties` (`spring.security.oauth2.resourceserver.jwt.*`). Los valores por defecto apuntan al proyecto de Supabase y se pueden pisar con variables de entorno:

| Variable | Default |
|---|---|
| `SUPABASE_JWT_ISSUER_URI` | `https://zprznayvpeijjoiknird.supabase.co/auth/v1` |
| `SUPABASE_JWK_SET_URI` | `https://zprznayvpeijjoiknird.supabase.co/auth/v1/.well-known/jwks.json` |
| `SUPABASE_JWT_AUDIENCE` | `authenticated` |
| `SUPABASE_JWT_ALGORITHMS` | `ES256` (sin esto Spring asume RS256 y rechaza todos los tokens) |

No hace falta ningún secreto: los tokens se firman con una clave asimétrica y las claves públicas se leen del JWKS.

### `shared/`

Clases reutilizables que pueden ser usadas por cualquier feature.

```
shared/
├── exception/
│   ├── GlobalExceptionHandler.java   → maneja errores de forma centralizada
│   └── ResourceNotFoundException.java
└── response/
    └── ApiResponse.java              → estructura estándar de respuesta de la API
```

---

## Tecnologías

- **Java 25**
- **Spring Boot 4.1.2**
- **Maven 3.9.11**
- **PostgreSQL** (via Supabase)

---

## Documentación adicional

La carpeta [`docs/`](./docs/) contiene documentación técnica adicional:

- [`docs/api.md`](./docs/api.md) — Referencia de endpoints: qué recibe, qué devuelve y qué hace cada uno, cómo encadenarlos en el wizard de compra y datos de prueba. **Punto de partida para quien trabaje en el frontend.**
- [`docs/openapi.yaml`](./docs/openapi.yaml) — Especificación OpenAPI 3.0.3 de la API REST del Backend Core.
- [`docs/db.md`](./docs/db.md) — Esquema de la base de datos (Supabase / PostgreSQL).
- [`docs/checkout.md`](./docs/checkout.md) — Compra de paquetes: reglas de negocio, arquitectura y limitaciones.
- [`docs/seguridad.md`](./docs/seguridad.md) — Qué se hizo en seguridad, por qué, y qué tiene que tener en cuenta el equipo.
- [`docs/performance-y-zap.md`](./docs/performance-y-zap.md) — Guía y plantillas de evidencia para pruebas de carga (k6), escaneos dinámicos (OWASP ZAP) y estabilidad de CI.
- [`docs/DECLARACION_USO_IA.md`](./docs/DECLARACION_USO_IA.md) — Declaración formal de uso de IA, gobernanza, bitácora de errores corregidos y roadmap SDLC (Eje E + G8).

A medida que crezca el proyecto, se van a ir sumando ahí documentos explicando la lógica de negocio de cada feature y decisiones de arquitectura relevantes.