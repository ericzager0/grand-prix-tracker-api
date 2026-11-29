import http from 'k6/http';
import { check, sleep } from 'k6';

const BASE_URL = (__ENV.BASE_URL || 'http://localhost:8080').replace(/\/+$/, '');
const AUTH_TOKEN = __ENV.AUTH_TOKEN || '';
const BOOKING_PAYLOAD = __ENV.BOOKING_PAYLOAD || '';
const FALLBACK_EVENT_ID = '992ae124-3d59-4adb-9fd2-f0e825c605e8';
const DEFAULT_TICKET_ID = '55555555-0000-4000-8000-000000000001';

export const options = {
  vus: Number(__ENV.K6_VUS || 50),
  duration: __ENV.K6_DURATION || '5m',
  thresholds: {
    http_req_duration: ['p(95)<500'],
    http_req_failed: ['rate<0.01'],
  },
};

function safeJson(response) {
  try {
    return response.json();
  } catch (_) {
    return null;
  }
}

export default function () {
  // 1. Endpoint crítico público: catálogo de eventos F1
  const eventsRes = http.get(`${BASE_URL}/events`, {
    tags: { endpoint: 'GET /events' },
  });
  const eventsBody = safeJson(eventsRes);

  check(eventsRes, {
    'GET /events status 200': (r) => r.status === 200,
    'GET /events success true y data no vacío': () =>
      Boolean(eventsBody && eventsBody.success === true && Array.isArray(eventsBody.data) && eventsBody.data.length > 0),
  });

  let eventId = FALLBACK_EVENT_ID;
  if (eventsBody && Array.isArray(eventsBody.data) && eventsBody.data.length > 0) {
    const sample = eventsBody.data[__ITER % eventsBody.data.length];
    if (sample && sample.idEvento) {
      eventId = sample.idEvento;
    }
  }

  // 2. Endpoint crítico público: entradas disponibles por evento
  const ticketsRes = http.get(`${BASE_URL}/events/${eventId}/tickets`, {
    tags: { endpoint: 'GET /events/{id}/tickets' },
  });
  const ticketsBody = safeJson(ticketsRes);

  check(ticketsRes, {
    'GET /events/{id}/tickets status 200': (r) => r.status === 200,
    'GET /events/{id}/tickets success true': () => Boolean(ticketsBody && ticketsBody.success === true),
  });

  // 3. Endpoint crítico de reserva (con JWT) o catálogo de hoteles (modo determinístico sin JWT)
  if (AUTH_TOKEN) {
    const payload =
      BOOKING_PAYLOAD ||
      JSON.stringify({
        idEvento: FALLBACK_EVENT_ID,
        entradas: [{ idEntrada: DEFAULT_TICKET_ID, cantidad: 1 }],
        habitaciones: [],
        vuelos: [],
        pago: {
          tipo: 'Credito',
          ultimos4Digitos: '4242',
          fechaExpiracion: '12/29',
          nombre_titular: 'Load Test User',
        },
        incluyeTransporte: false,
      });

    const bookingRes = http.post(`${BASE_URL}/bookings`, payload, {
      headers: {
        'Content-Type': 'application/json',
        Authorization: `Bearer ${AUTH_TOKEN}`,
      },
      tags: { endpoint: 'POST /bookings' },
    });
    const bookingBody = safeJson(bookingRes);

    check(bookingRes, {
      'POST /bookings sin error 5xx': (r) => r.status < 500,
      'POST /bookings devuelve ApiResponse JSON': () => Boolean(bookingBody && typeof bookingBody.success === 'boolean'),
    });
  } else {
    const hotelsRes = http.get(`${BASE_URL}/events/${eventId}/hotels`, {
      tags: { endpoint: 'GET /events/{id}/hotels' },
    });
    const hotelsBody = safeJson(hotelsRes);

    check(hotelsRes, {
      'GET /events/{id}/hotels status 200': (r) => r.status === 200,
      'GET /events/{id}/hotels success true': () => Boolean(hotelsBody && hotelsBody.success === true),
    });
  }

  sleep(0.5);
}

function metricValue(metrics, name, stat) {
  const m = metrics && metrics[name] && metrics[name].values;
  return m && typeof m[stat] === 'number' ? m[stat] : 0;
}

function formatMs(val) {
  return `${val.toFixed(2)} ms`;
}

function formatPct(val) {
  return `${(val * 100).toFixed(2)}%`;
}

export function handleSummary(data) {
  const metrics = data.metrics || {};
  const p50 = metricValue(metrics, 'http_req_duration', 'med');
  const p90 = metricValue(metrics, 'http_req_duration', 'p(90)');
  const p95 = metricValue(metrics, 'http_req_duration', 'p(95)');
  const p99 = metricValue(metrics, 'http_req_duration', 'p(99)');
  const avg = metricValue(metrics, 'http_req_duration', 'avg');
  const reqCount = metricValue(metrics, 'http_reqs', 'count');
  const reqRate = metricValue(metrics, 'http_reqs', 'rate');
  const failRate = metricValue(metrics, 'http_req_failed', 'rate');
  const checksRate = metricValue(metrics, 'checks', 'rate');
  const vusMax = metricValue(metrics, 'vus_max', 'max');

  const p95Passed = p95 < 500;
  const failRatePassed = failRate < 0.01;
  const overallPassed = p95Passed && failRatePassed;

  const summaryJson = {
    timestamp: new Date().toISOString(),
    config: {
      baseUrl: BASE_URL,
      vus: options.vus,
      duration: options.duration,
      authenticatedBookingsMode: Boolean(AUTH_TOKEN),
    },
    thresholds: {
      p95Under500ms: { target: '< 500 ms', actualMs: Number(p95.toFixed(2)), passed: p95Passed },
      errorRateUnder1Pct: { target: '< 1.00%', actualRate: Number(failRate.toFixed(6)), passed: failRatePassed },
      overallPassed,
    },
    metrics: {
      http_req_duration_ms: {
        avg: Number(avg.toFixed(2)),
        p50: Number(p50.toFixed(2)),
        p90: Number(p90.toFixed(2)),
        p95: Number(p95.toFixed(2)),
        p99: Number(p99.toFixed(2)),
      },
      http_reqs: {
        count: reqCount,
        ratePerSec: Number(reqRate.toFixed(2)),
      },
      http_req_failed_rate: Number(failRate.toFixed(6)),
      checks_pass_rate: Number(checksRate.toFixed(6)),
      vus_max: vusMax,
    },
  };

  const badge = (ok) =>
    `<span style="padding:2px 8px;border-radius:4px;font-weight:bold;color:#fff;background:${ok ? '#15803d' : '#b91c1c'}">${ok ? 'PASS' : 'FAIL'}</span>`;

  const html = `<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <title>k6 Load Test Report — Grand Prix Tracker Backend</title>
  <style>
    body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; margin: 2rem; color: #111827; background: #f9fafb; }
    .card { background: #fff; border: 1px solid #e5e7eb; border-radius: 8px; padding: 1.5rem; max-width: 860px; margin: 0 auto 1.5rem; }
    h1 { margin-top: 0; font-size: 1.5rem; }
    table { width: 100%; border-collapse: collapse; margin-top: 1rem; }
    th, td { text-align: left; padding: 0.65rem 0.75rem; border-bottom: 1px solid #e5e7eb; }
    th { background: #f3f4f6; font-weight: 600; }
    .meta { color: #4b5563; font-size: 0.9rem; }
  </style>
</head>
<body>
  <div class="card">
    <h1>Reporte de Carga k6 — Grand Prix Tracker Backend ${badge(overallPassed)}</h1>
    <p class="meta">Base URL: <code>${BASE_URL}</code> | VUs: <strong>${options.vus}</strong> | Duración: <strong>${options.duration}</strong> | Fecha: ${summaryJson.timestamp}</p>
    <h2>Thresholds (SLA)</h2>
    <table>
      <thead><tr><th>Criterio</th><th>Objetivo</th><th>Resultado</th><th>Estado</th></tr></thead>
      <tbody>
        <tr><td>Latencia p(95)</td><td>&lt; 500 ms</td><td>${formatMs(p95)}</td><td>${badge(p95Passed)}</td></tr>
        <tr><td>Tasa de errores HTTP</td><td>&lt; 1.00%</td><td>${formatPct(failRate)}</td><td>${badge(failRatePassed)}</td></tr>
      </tbody>
    </table>
    <h2>Métricas Detalladas</h2>
    <table>
      <thead><tr><th>Métrica</th><th>Valor</th></tr></thead>
      <tbody>
        <tr><td>Total Requests (<code>http_reqs</code>)</td><td>${reqCount} (${reqRate.toFixed(2)} req/s)</td></tr>
        <tr><td>VUs Máximos (<code>vus_max</code>)</td><td>${vusMax}</td></tr>
        <tr><td>Checks Aprobados</td><td>${formatPct(checksRate)}</td></tr>
        <tr><td>Latencia Promedio (<code>avg</code>)</td><td>${formatMs(avg)}</td></tr>
        <tr><td>Latencia p(50)</td><td>${formatMs(p50)}</td></tr>
        <tr><td>Latencia p(90)</td><td>${formatMs(p90)}</td></tr>
        <tr><td>Latencia p(95)</td><td>${formatMs(p95)}</td></tr>
        <tr><td>Latencia p(99)</td><td>${formatMs(p99)}</td></tr>
      </tbody>
    </table>
  </div>
</body>
</html>
`;

  return {
    'perf-results/k6-summary.json': JSON.stringify(summaryJson, null, 2),
    'perf-results/k6-summary.html': html,
  };
}
