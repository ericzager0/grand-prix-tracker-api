# Pruebas de Carga (k6), Escaneos Dinámicos (OWASP ZAP) y Estabilidad de CI

Esta guía documenta cómo ejecutar y recopilar evidencia reproducible de:
1. **Prueba de carga con k6** (`50 VUs`, `5m`, SLA `p(95) < 500 ms` y `error rate < 1%`).
2. **Escaneos dinámicos DAST con OWASP ZAP** (Baseline Backend, Baseline Frontend y API Active Scan con OpenAPI 3.0.3).
3. **Estabilidad de pipelines CI** (3 corridas consecutivas en verde mediante `workflow_dispatch`).

---

## 1. Justificación Técnica del Entorno de Ejecución

Los escaneos dinámicos (OWASP ZAP) y la prueba de carga (k6) se ejecutan contra el **stack completo reproducible en `docker compose`** (`postgres:17-alpine`, `wiremock/wiremock:3.9.1`, `backend` Spring Boot `:8080` y `frontend` Next.js `:3000`) en lugar de apuntar directamente al despliegue en **Render Free Tier / Vercel / Supabase**:

- **Aislamiento de datos productivos:** evita contaminar la base de datos de producción en Supabase o descontar stock real en el sistema SOAP compartido.
- **Eliminación de ruido externo:** Render Free Tier presenta *cold starts* y límites de concurrencia/rate-limiting compartidos que distorsionan percentiles reales (`p95`/`p99`) de la aplicación.
- **Seguridad y cumplimiento:** el escaneo activo (ZAP Active Scan) inyecta payloads de fuzzing que no deben ejecutarse sobre infraestructura compartida de terceros ni sobre producción.
- **Reproducibilidad 100% en CI:** cualquier integrante del equipo o evaluador puede disparar los workflows con un clic desde GitHub Actions y descargar los artefactos HTML/JSON generados.

---

## 2. Ejecución desde GitHub Actions (Recomendado)

### 2.1 Prueba de Carga k6 (`perf-k6.yml`)
1. Ir al repositorio **`DAII-GP_Tracker-Back`** -> pestaña **Actions**.
2. Seleccionar el workflow **`Performance Load Test (k6)`**.
3. Hacer clic en **Run workflow** (rama `main`):
   - `vus`: `50` (por defecto)
   - `duration`: `5m` (por defecto; para prueba rápida se puede usar `1m`)
   - `auth_token`: opcional (si se provee un JWT válido de Supabase, prueba `POST /bookings`; si se deja vacío, ejecuta el flujo determinístico `GET /events` -> `GET /events/{id}/tickets` -> `GET /events/{id}/hotels`).
4. Al finalizar, descargar el artefacto **`k6-load-test-report`** (`perf-results/k6-summary.html` y `perf-results/k6-summary.json`).

### 2.2 Escaneos Dinámicos OWASP ZAP (`security-zap.yml`)
1. Ir al repositorio **`DAII-GP_Tracker-Back`** -> pestaña **Actions**.
2. Seleccionar el workflow **`Dynamic Security Scan (OWASP ZAP)`**.
3. Hacer clic en **Run workflow** (rama `main`):
   - `auth_token`: opcional (si se provee un JWT válido, ZAP Active Scan lo inyecta en el header `Authorization` enmascarado con `::add-mask::`).
4. Revisar el resumen generado automáticamente en el **Job Summary** (Quality Gate: `0` alertas `High`) y descargar el artefacto **`zap-security-reports`**:
   - `zap-backend-baseline.html` / `.json` / `.md`
   - `zap-frontend-baseline.html` / `.json` / `.md`
   - `zap-api-active.html` / `.json` / `.md`

### 2.3 Verificación de 3 Corridas Consecutivas en CI (`ci.yml`)
1. En **`DAII-GP_Tracker-Back`** -> **Actions** -> **`CI`** -> **Run workflow** (repetir hasta completar 3 corridas consecutivas en verde sobre `main`).
2. En **`grand-prix-tracker-web`** -> **Actions** -> **`CI`** -> **Run workflow** (repetir hasta completar 3 corridas consecutivas en verde sobre `main`).

---

## 3. Ejecución Local (con Docker)

### k6 en local
```bash
docker compose up -d --build postgres ticketing-mock backend
mkdir -p perf-results && chmod 777 perf-results
docker run --rm --network host \
  -v "$PWD/perf:/perf:ro" \
  -v "$PWD/perf-results:/perf-results" \
  -w / \
  -e BASE_URL=http://localhost:8080 \
  -e K6_VUS=50 \
  -e K6_DURATION=5m \
  grafana/k6:latest run /perf/load-test.js
docker compose down -v
```

### OWASP ZAP en local
```bash
docker compose up -d --build
mkdir -p zap-results && chmod 777 zap-results

# Baseline Backend
docker run --rm --network host -v "$PWD:/zap/wrk:rw" ghcr.io/zaproxy/zaproxy:stable \
  zap-baseline.py -t http://localhost:8080/events -c security/zap/rules.tsv \
  -r zap-results/zap-backend-baseline.html -J zap-results/zap-backend-baseline.json -I

# Baseline Frontend
docker run --rm --network host -v "$PWD:/zap/wrk:rw" ghcr.io/zaproxy/zaproxy:stable \
  zap-baseline.py -t http://localhost:3000 -c security/zap/rules.tsv \
  -r zap-results/zap-frontend-baseline.html -J zap-results/zap-frontend-baseline.json -I

# API Active Scan (OpenAPI)
docker run --rm --network host -v "$PWD:/zap/wrk:rw" ghcr.io/zaproxy/zaproxy:stable \
  zap-api-scan.py -t /zap/wrk/docs/openapi.yaml -f openapi -O http://localhost:8080 \
  -c security/zap/rules.tsv -r zap-results/zap-api-active.html -J zap-results/zap-api-active.json -I

docker compose down -v
```

---

## 4. Plantillas de Evidencia Final

### 4.1 Resultados de Carga k6 (`50 VUs`, `5m`)

| Escenario | VUs | Duración | Throughput (`req/s`) | Latencia `p50` | Latencia `p90` | Latencia `p95` (SLA `<500 ms`) | Latencia `p99` | Tasa de Error (SLA `<1%`) | Estado |
|---|---:|---|---:|---:|---:|---:|---:|---:|---|
| Flujo crítico Backend (`GET /events`, `/tickets`, `/hotels` o `POST /bookings`) | 50 | 5m | _pendiente_ | _pendiente_ | _pendiente_ | _pendiente_ | _pendiente_ | _pendiente_ | _PASS/FAIL_ |

### 4.2 Resultados OWASP ZAP (DAST)

| Escaneo | Target | High (`riskcode=3`) | Medium (`riskcode=2`) | Low (`riskcode=1`) | Informational (`riskcode=0`) | Justificación / Mitigación |
|---|---|---:|---:|---:|---:|---|
| ZAP Baseline Backend | `http://localhost:8080/events` | _0_ | _pendiente_ | _pendiente_ | _pendiente_ | Reglas locales HTTP (`10035`, `10049`) documentadas en `security/zap/rules.tsv` |
| ZAP Baseline Frontend | `http://localhost:3000` | _0_ | _pendiente_ | _pendiente_ | _pendiente_ | Cabeceras defensivas configuradas en `next.config.ts` |
| ZAP API Active Scan | `docs/openapi.yaml` -> `:8080` | _0_ | _pendiente_ | _pendiente_ | _pendiente_ | Validación estricta de DTOs + JWT ES256 + `GlobalExceptionHandler` |

### 4.3 Estabilidad de CI (3 Corridas Consecutivas en Verde)

| Repositorio | Corrida #1 (Run ID / Fecha) | Corrida #2 (Run ID / Fecha) | Corrida #3 (Run ID / Fecha) | Resultado |
|---|---|---|---|---|
| `DAII-GP_Tracker-Back` (`ci.yml`) | _pendiente_ | _pendiente_ | _pendiente_ | _3/3 GREEN_ |
| `grand-prix-tracker-web` (`ci.yml`) | _pendiente_ | _pendiente_ | _pendiente_ | _3/3 GREEN_ |
