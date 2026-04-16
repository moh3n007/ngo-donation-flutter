# API Integration

## Overview

This document defines how the mobile application integrates with the backend APIs.

The backend is the **single source of truth**. All API interactions must flow through the Clean Architecture layers.

For OpenAPI client generation and regeneration, see `docs/openapi-regeneration.md`. For folder layout, see `docs/folder-structure.md`.

---

## Data flow

Forward:

```
UI → Provider → UseCase → Repository → DataSource → API Client
```

Reverse:

```
API → DTO → Mapper → Domain Entity → UI State
```

Never call APIs directly from UI, providers, or domain layer.

---

## Data sources

- Wrap the generated API client
- Handle raw responses
- Return DTOs or raw models
- Contain no business logic or UI logic

---

## Repositories

- Implement domain repository interfaces
- Coordinate data sources
- Map DTOs to domain entities using mappers
- Handle errors and convert them into domain failures
- Never expose DTOs outside the data layer

---

## DTOs

- Represent API request/response structures
- Must match backend structure exactly
- May wrap generated models if needed
- Must not appear in domain or presentation layers

---

## Mappers

- Convert between DTO and Domain Entity
- Must be explicit — no implicit conversions
- Keep mapping logic centralized and reusable

---

## Error handling

The API uses a structured error format (e.g. ProblemDetails).

Strategy:
- Map API errors to domain-level failure objects
- Expose clean error states to UI
- UI must never depend on raw API error format or HTTP response details

---

## Authentication in API calls

- Access token is attached automatically via auth interceptor
- Refresh token is handled centrally by refresh interceptor
- Do not handle tokens manually in individual API calls

For full auth flow details, see `docs/auth-session-rules.md`.

---

## Interceptors

Required interceptors:

- **Auth interceptor** — attaches access token to every request
- **Refresh interceptor** — detects 401, triggers refresh, retries original request
- **Logging interceptor** — logs requests/responses in development only

---

## Pagination

Many endpoints support pagination.

Rules:
- Always use `page` and `pageSize` parameters
- Handle `totalCount` and `totalPages` from responses
- Implement a consistent pagination model reused across features

---

## Filtering and searching

Some endpoints support search, filtering, and sorting.

Rules:
- Pass query parameters correctly
- Do not hardcode filter values
- Expose flexibility to domain use cases

---

## API features mapping

Backend modules available:

| Backend module | App feature |
|---------------|-------------|
| Auth | Auth |
| Donor | Donor Profile |
| Donation | Donation |
| Inventory | Inventory |
| AidRequest | Aid Requests |
| Notifications | Notifications |
| Health | (internal/diagnostic) |

---

## Enum handling

Some backend enums are numeric without clear labels.

Rules:
- Never guess enum meanings
- Refer to `docs/enum-mapping.md` for mappings
- If mapping is missing, treat values safely and leave a TODO

---

## Time handling

- Treat all timestamps as UTC unless specified otherwise
- Convert to local time only in the presentation layer

---

## What to avoid

- Direct API usage in UI
- Exposing DTOs to domain or presentation
- Mixing API logic with business logic
- Duplicating mapping logic across features
- Guessing backend behavior not documented in the contract
