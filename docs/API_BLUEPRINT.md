# Suggested API blueprint for ZeroH

All endpoints below are proposed for a new backend; they are not extracted original endpoints.

- `POST /auth/login`
- `GET /me`
- `GET/POST /customers`
- `GET/POST /service-requests`
- `PATCH /service-requests/{id}`
- `GET/POST /complaints`
- `PATCH /complaints/{id}/status`
- `GET/POST /installations`
- `POST /attendance/check-in`
- `POST /dealer-visits`
- `GET/POST /leads`
- `POST /sales-declarations`
- `GET/POST /contracts`
- `POST /payments/intents`
- `POST /payments/webhooks`
- `GET/POST /spare-requests`
- `POST /documents`
- `GET /reports/sla`

Recommended: server-side role authorization, audit history, pagination, idempotent payment webhooks, upload validation, TLS, and environment-specific configuration.
