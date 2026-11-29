# Declaración de Uso de Inteligencia Artificial (Eje E + Gate G8)

## 1. Ficha Institucional y Declaración Formal

| Campo | Detalle |
|---|---|
| **Proyecto** | **Grand Prix Tracker** — Plataforma integral de seguimiento y reserva de paquetes de Fórmula 1 |
| **Asignatura / Marco** | Desarrollo de Aplicaciones II (DAII) — Trabajo Práctico Obligatorio (TPO) |
| **Alcance Multirrepositorio** | 1. **Backend Core:** `DAII-GP_Tracker-Back` (Spring Boot 4.1.2 / Java 25)<br>2. **Frontend Web:** `grand-prix-tracker-web` (Next.js / React / TypeScript / Playwright)<br>3. **Microservicios ETL / Middleware:** `microservice_ticketing_gp`, `MicroService_Booking_flights_GT`, `MicroService_Booking_hotels_GT`<br>4. **Sistema SOAP Legado:** `Soap_Ticketing_F1` |
| **Versión del documento** | 2.0 (reubicado desde la raíz hacia `docs/DECLARACION_USO_IA.md`) |

**Declaración de transparencia académica y responsabilidad humana:**  
El equipo de **Grand Prix Tracker** declara de manera explícita, íntegra y trazable el uso de herramientas de Inteligencia Artificial generativa como soporte de ingeniería durante el ciclo de desarrollo, aseguramiento de calidad (QA), hardening de seguridad (AppSec) y automatización de pipelines CI/CD.  
Todas las decisiones de arquitectura, reglas de negocio, diseño de contratos REST/SOAP, controles de seguridad y criterios de aceptación fueron definidas, revisadas y validadas por los integrantes del equipo. El equipo asume la **responsabilidad total** sobre la autoría, calidad, corrección y funcionamiento del software entregado.

---

## 2. Matriz Detallada de Herramientas de IA Utilizadas

| Herramienta / Modelo y Versión | Uso Concreto | Prompt Representativo Real | Salida Aceptada | Qué se Corrigió o Descartó | Verificación Real Ejecutada |
|---|---|---|---|---|---|
| **Google Antigravity (Orquestación Multi-Agente: `planner`, `developer`, `security-qa`, `reviewer`) — Modelos Gemini 2.5 / Gemini 3** | Planificación técnica, ampliación de suites de tests unitarios/seguridad/integración/contrato, hardening AppSec, configuración de JaCoCo, PITest, Playwright, axe-core, k6, OWASP ZAP y pipelines CI/CD. | *"Implementá tests reales de validación criptográfica JWT ES256 (P-256), pruebas negativas BOLA/Mass Assignment/SQLi/XSS, Testcontainers PostgreSQL 17 y contratos OpenAPI/XSD/Postman sin modificar código productivo en `src/main/java/**`."* | Suites `JwtSecurityValidationTest`, `ApiSecurityHardeningTest`, `BookingPersistenceIT`, `ApiContractTest`, especificación `docs/openapi.yaml`, colección Postman v2.1, scripts k6 y workflows `ci.yml`, `perf-k6.yml`, `security-zap.yml`. | Se descartó `NotificationType.INFO` (alucinación de enum; reemplazado por `SYSTEM`/`REMINDER`), se rechazó el uso de `secrets.` en expresiones `if:` de GitHub Actions y se actualizó `pitest-maven` de `1.19.1` a `1.30.2` por incompatibilidad con Java 25. | `.\mvnw.cmd "-Djava.version=24" clean verify` (`202` tests Surefire, `0` fallos, JaCoCo `94.54%` líneas / `79.60%` ramas), PITest `1.30.2` (`93.84%` mutation score, ASM `9.11`), `git status --short` confirmando `0` cambios en `src/main/**`, y corridas reales en GitHub Actions. |
| **Google Antigravity (Subagente `security-qa` / Auditoría AppSec)** | Revisión independiente de código, búsqueda de vulnerabilidades OWASP Top 10 / CWE, validación de idempotencia, control de límites de memoria y validación de workflows CI/CD. | *"Auditá el código y los workflows generados, verificá que no existan trampas en tests (`@Disabled`, `assertTrue(true)`), secretos hardcodeados ni brechas de DoS o validación de entrada."* | Reportes formales `.agents/state/qa_report.md` con hallazgos trazables (`SEC-H01`, `SEC-H02`), checklist AppSec y veredicto binario `STATUS: APPROVED / REJECTED`. | Rechazó la primera entrega de idempotencia en Flights y Hotels (`STATUS: REJECTED`) por ausencia de límite máximo de entradas en caché y falta de validación regex en `Idempotency-Key`. | Verificación de tests dedicados (`shouldBoundIdempotencyStoreSizeToMaxEntries`, `SEC-28`, `SEC-29`), escaneos **Trivy** (`CRITICAL,HIGH`), **Gitleaks v2** y auditoría de `git status` en los 6 repositorios. |
| **Asistentes de IA en IDE (Autocompletado y soporte puntual con Gemini)** | Generación de *boilerplate* repetitivo (DTOs, mappers, fixtures de prueba), asistencia en plantillas HTML de emails transaccionales y redacción inicial de documentación técnica. | *"Generá el mapeo entre `EventoF1ResponseDto` y `EventoSoapDto` preservando null-safety en todos los niveles anidados (circuito, ciudad, país)."* | Estructura base de DTOs, mappers, fixtures de pruebas frontend Playwright y borradores iniciales de `README.md` y documentación técnica. | Se descartaron sugerencias de configuración de `pnpm` con Node 20 y caché innecesaria en jobs de escaneo, así como configuraciones de CORS demasiado permisivas. | Compilación Maven/TypeScript (`pnpm typecheck`, `pnpm lint`, `pnpm build`), suite Playwright E2E + responsive + accesibilidad (`axe-core`) y revisión humana línea por línea en cada PR. |

---

## 3. Gobernanza, Autoría Humana, Política Anti-Alucinación y Privacidad

### 3.1 Flujo de Gobernanza y Revisión Humana
Todo cambio asistido por IA siguió un flujo estricto de control de calidad en múltiples capas:
1. **Especificación previa (`planner`):** definición escrita de alcance, archivos permitidos y restricciones de aislamiento antes de escribir código.
2. **Implementación acotada (`developer`):** ejecución estricta del plan respetando convenciones del repositorio y preservando código productivo desplegado cuando corresponde.
3. **Auditoría independiente (`security-qa`):** evaluación AppSec y QA Automation con capacidad real de bloqueo (`STATUS: REJECTED`), exigiendo remediación y re-auditoría antes de continuar.
4. **Revisión humana y CI obligatorio:** ningún cambio se da por válido hasta que el equipo revisa el diff y los pipelines de GitHub Actions (`build-and-test`, `newman-contract`, `security-scan`, `build-and-e2e`) finalizan en verde.

### 3.2 Política de Privacidad y Manejo de Secretos
- **Cero secretos reales en prompts:** nunca se enviaron contraseñas de Supabase, API keys de Brevo, tokens JWT reales de usuarios ni `SONAR_TOKEN` en prompts o archivos versionados.
- **Placeholders y variables de entorno:** todos los ejemplos, colecciones Postman y pruebas emplean exclusivamente valores sintéticos (claves EC P-256 generadas dinámicamente en memoria en `JwtSecurityValidationTest`, tokens ficticios `sb_publishable_ci_dummy_key_not_a_secret`, variables `{{accessToken}}`).
- **Enmascaramiento y detección automática:** los workflows con inputs opcionales sensibles (`perf-k6.yml`, `security-zap.yml`) aplican `::add-mask::$AUTH_TOKEN`, y todos los repositorios ejecutan **Gitleaks v2** en CI con allowlists estrictamente acotadas en `.gitleaks.toml`.

### 3.3 Política Anti-Alucinación (Verificación Empírica Obligatoria)
Ninguna versión de librería, firma de API, comando de Docker/CLI ni regla de GitHub Actions sugerida por IA se acepta por confianza:
- Toda dependencia o plugin se valida descargando y ejecutando el build real (`mvnw`, `pnpm`).
- Toda regla de YAML/workflow se valida con parser (`js-yaml`) y ejecución real en GitHub Actions.
- Toda afirmación de cobertura o mutación se respalda exclusivamente con reportes generados en ejecución (`jacoco.xml`, `pit-reports`, reportes Playwright).

---

## 4. Bitácora de 4 Errores Reales de IA Detectados y Corregidos

### Caso 1 — Expresión inválida de `secrets.` en `if:` de GitHub Actions (`CI / Workflows`)
- **Síntoma:** Al ejecutar el pipeline de GitHub Actions en los repositorios Java, el workflow falló en fase de validación inicial con el error `Unrecognized named-value: 'secrets'`.
- **Causa Raíz:** La IA generó una condición `if: ${{ secrets.SONAR_TOKEN != '' }}` directamente a nivel de job/step, patrón prohibido por el motor de expresiones de GitHub Actions (el contexto `secrets` no está disponible en `if:` a nivel de job).
- **Cómo se Detectó:** Ejecución real del workflow en GitHub Actions y auditoría posterior sobre todos los archivos `.github/workflows/ci.yml`.
- **Corrección Aplicada:** Se eliminó el 100% de las referencias a `secrets.` en `if:`, se movió SonarCloud al interior del job `build-and-test` y se incorporó un step previo `Check SonarCloud Token` (`id: sonar`) que evalúa `SONAR_TOKEN` vía `env:` sin imprimirlo y escribe `enabled=true|false` en `$GITHUB_OUTPUT`, condicionado luego con `if: steps.sonar.outputs.enabled == 'true'`.

### Caso 2 — Incompatibilidad de PITest con Bytecode de Java 25 (`Unsupported class file major version 69`)
- **Síntoma:** En GitHub Actions con JDK 25 (`temurin`), el paso `./mvnw -B org.pitest:pitest-maven:mutationCoverage` en `DAII-GP_Tracker-Back` falló al analizar clases compiladas con error `Unsupported class file major version 69`.
- **Causa Raíz:** La versión inicialmente propuesta por la IA (`org.pitest:pitest-maven:1.19.1` con `pitest-junit5-plugin:1.2.2`) dependía transitivamente de **ASM `9.7.1`**, que solo soporta bytecode hasta Java 24 (major version 68). En local (JDK 24) pasaba, pero en CI (JDK 25) rompía.
- **Cómo se Detectó:** Ejecución real del pipeline `CI` en GitHub Actions con `java-version: '25'`.
- **Corrección Aplicada:** Se actualizó quirúrgicamente `pom.xml` a `org.pitest:pitest-maven:1.30.2` y `org.pitest:pitest-junit5-plugin:1.2.3`, verificando en el log de Maven la resolución de **`org.ow2.asm:asm:9.11`** (soporte nativo para Java 25 / major 69) y manteniendo un mutation score de **`93.84%`** (`137/146`).

### Caso 3 — Hallazgos AppSec en Filtros de Idempotencia (`SEC-H01` y `SEC-H02`)
- **Síntoma:** Dos vulnerabilidades de seguridad de severidad Alta en los microservicios `MicroService_Booking_flights_GT` y `MicroService_Booking_hotels_GT`:
  1. **`SEC-H01` (CWE-400 / CWE-770):** El mapa en memoria de claves de idempotencia no tenía límite máximo de entradas, habilitando agotamiento de memoria (*Denial of Service*) ante tráfico malicioso con claves únicas.
  2. **`SEC-H02` (CWE-20):** En `MicroService_Booking_hotels_GT`, el header `Idempotency-Key` no validaba formato ni longitud antes de procesarse.
- **Causa Raíz:** La implementación inicial generada priorizó la funcionalidad feliz de replay/conflicto (`200`/`409`) omitiendo acotar el crecimiento de la estructura en memoria y validar estrictamente el formato de la clave.
- **Cómo se Detectó:** Auditoría independiente del subagente `security-qa`, que emitió `STATUS: REJECTED` en `.agents/state/qa_report.md` bloqueando el avance hasta su remediación.
- **Corrección Aplicada:** Se implementó `MAX_IDEMPOTENCY_ENTRIES = 1000` con purga de expiradas y desalojo controlado en `EndpointSecurityFilter` (Flights) y `ApiSecurityFilter` (Hotels), se agregó `SAFE_IDEMPOTENCY_KEY_PATTERN` (`^[a-zA-Z0-9_\-:.]{1,100}$`) devolviendo `400 Bad Request` RFC 9457 Problem Details, y se verificó con tests dedicados (`shouldBoundIdempotencyStoreSizeToMaxEntries`, `SEC-28`, `SEC-29`), obteniendo luego `STATUS: APPROVED`.

### Caso 4 — Fallos en CI de Frontend por Node 20 con `pnpm@11` y `cache: "pnpm"` sin instalación (`grand-prix-tracker-web`)
- **Síntoma:** El pipeline `CI` de `grand-prix-tracker-web` falló en dos frentes:
  1. `ERR_UNKNOWN_BUILTIN_MODULE: node:sqlite` al ejecutar `pnpm@11.15.1` bajo `node-version: "20"`.
  2. `Path Validation Error` en el job `security-scan` al configurar `cache: "pnpm"` en `actions/setup-node@v4` sin ejecutar previamente la resolución del store.
- **Causa Raíz:** La IA asumió Node 20 LTS por defecto sin contrastar el requisito de módulo nativo `node:sqlite` introducido por `pnpm 11`, y replicó la directiva `cache: "pnpm"` en un job que no utilizaba `pnpm install`.
- **Cómo se Detectó:** Ejecución real del workflow `CI` en GitHub Actions sobre `grand-prix-tracker-web`.
- **Corrección Aplicada:** Se actualizó `node-version` a `"22"` en ambos jobs (`build-and-e2e` y `security-scan`) y se removió `cache: "pnpm"` del job `security-scan`, logrando corridas 100% en verde.

---

## 5. Plan de IA por Usar (Roadmap SDLC)

| Herramienta / Capacidad Futura | Fase del SDLC | Objetivo Medible | Riesgo y Control de Mitigación |
|---|---|---|---|
| **Revisión semántica asistida de Pull Requests (IA + reglas AppSec)** | Revisión de código / CI | Reducir en `>= 30%` el tiempo de detección de defectos de autorización (BOLA/IDOR) y validaciones faltantes antes del merge. | **Riesgo:** falsos positivos o exceso de confianza.<br>**Control:** la IA solo comenta/sugiere; la aprobación final exige revisor humano + Quality Gate de CI. |
| **Generación asistida de escenarios de carga k6 y perfiles de fuzzing OWASP ZAP** | Testing de Performance y Seguridad (DAST) | Ampliar cobertura de flujos autenticados (`POST /bookings`, concurrencia de stock) manteniendo `p(95) < 500 ms`, error `< 1%` y `0` alertas `High`. | **Riesgo:** ejecutar tráfico agresivo contra producción.<br>**Control:** ejecución exclusiva contra stack aislado `docker compose` y enmascaramiento de tokens con `::add-mask::`. |
| **Triaje asistido de hallazgos SAST/SCA (SonarCloud, Trivy, Gitleaks)** | Mantenimiento y Operación | Clasificar y proponer parches de CVEs `CRITICAL`/`HIGH` y *code smells* en `< 48 h` desde su detección en CI. | **Riesgo:** actualización automática a versiones incompatibles (como ocurrió con PITest/ASM o Node/pnpm).<br>**Control:** toda actualización debe pasar `clean verify`, PITest y E2E Playwright en PR antes del merge. |
| **Sincronización asistida de contratos (`docs/openapi.yaml`, XSD y colección Postman)** | Diseño y Documentación | Mantener `100%` de paridad entre controladores REST/SOAP, OpenAPI 3.0.3 y colección Postman verificada por `ApiContractTest` y Newman. | **Riesgo:** divergencia entre documentación generada y comportamiento real.<br>**Control:** `ApiContractTest` y el job `newman-contract` validan automáticamente los contratos en cada push/PR. |

---

## 6. Testing de Funcionalidad de IA en Producción — `NO APLICA`

Se deja constancia formal de que la plataforma **Grand Prix Tracker** (en su Backend Core, Frontend Web, Microservicios ETL/Middleware y Sistema SOAP Legado) **no incorpora funcionalidades de Inteligencia Artificial, modelos LLM ni motores de inferencia de Machine Learning en tiempo de ejecución (producción)** —no existen chatbots, recomendadores basados en LLM, prompts productivos ni llamadas a APIs de inferencia desde la aplicación.

En consecuencia, el subcriterio de **testing de funcionalidad de IA en producción** (evaluación de alucinaciones en runtime, prompt injection sobre features de producto o métricas de precisión de modelos productivos) **NO APLICA** al presente sistema, conforme a la autorización y alcance acordados con la cátedra.
