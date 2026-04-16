# API Integration

## Overview

This document defines how the mobile application must integrate with the backend APIs.

The backend is the **single source of truth**.

All API interactions must follow a structured approach using:

- generated OpenAPI client
- data sources
- repositories
- mappers

---

## Core Principle

Never call APIs directly from:

- UI (widgets/screens)
- providers
- domain layer

All API communication must go through:

data layer → repository → use case → presentation

---

## OpenAPI Client

### Requirements

- must be generated using OpenAPI Generator
- must use `dart-dio` generator
- must be placed inside:
lib/generated/api_client/


### Rules

- do NOT edit generated files manually
- do NOT move generated files
- regenerate when API changes

---

## Data Flow
UI → Provider → UseCase → Repository → DataSource → API Client

Reverse flow:
API → DTO → Mapper → Domain Entity → UI State


---

## Data Layer Structure

Each feature must implement:
data/
datasources/
dto/
mappers/
repositories/


---

## Data Sources

### Purpose

- interact with generated API client
- handle raw responses

### Rules

- no business logic
- no UI logic
- return DTOs or raw models

---

## Repositories

### Purpose

- implement domain repository interfaces
- coordinate data sources
- map DTOs to domain entities

### Rules

- convert all API data into domain models
- handle errors and failures
- never expose DTOs outside data layer

---

## DTO (Data Transfer Objects)

### Purpose

- represent API request/response structure

### Rules

- must match backend structure
- may wrap generated models if needed
- must not be used in domain or presentation

---

## Mappers

### Purpose

Convert between:

- DTO ↔ Domain Entity

### Rules

- explicit mapping
- no implicit conversions
- reusable functions/classes

---

## Error Handling

### Backend error model

The API uses a structured error format (e.g. ProblemDetails).

### Strategy

- map API errors to domain failures
- expose clean error states to UI

### Rules

- UI must not depend on raw API error format
- do not pass HTTP responses to UI

---

## Authentication Handling

### Access Token

- attached automatically via interceptor

### Refresh Token

- handled centrally
- triggered when access token expires

### Rules

- do not handle tokens manually in each API call
- centralize logic in network layer

---

## Interceptors

Must include:

- auth interceptor (adds token)
- refresh interceptor (handles expired tokens)
- logging interceptor (dev only)

---

## Pagination

Many endpoints support pagination.

### Rules

- always use page and pageSize parameters
- handle totalCount and totalPages
- implement consistent pagination model across features

---

## Filtering & Searching

Some endpoints support:

- search
- filtering
- sorting

### Rules

- pass query parameters correctly
- do not hardcode filters
- expose flexibility to domain/use cases

---

## API Features Mapping

The following backend modules are available:

- Auth
- Donor
- Donation
- Inventory
- AidRequest
- Notifications
- Health

Each must map to a feature in the app.

---

## Enum Handling

Some enums are numeric and not fully described.

### Rules

- do NOT guess enum meanings
- refer to docs/enum-mapping.md
- if missing, treat values safely and leave TODO

---

## API Response Handling

### Success

- map to domain entity
- return clean data

### Failure

- map to domain failure
- propagate to UI as error state

---

## Logging

### Development

- log requests
- log responses
- log errors

### Production

- disable logs
- do not log sensitive data

---

## Time Handling

- treat all timestamps as UTC unless specified
- convert to local time only in presentation layer

---

## File Upload

Not supported.

Do not implement:

- multipart uploads
- file selection
- media handling

---

## Offline Behavior

Not required.

### Rules

- do not implement offline sync
- do not cache complex data
- minimal caching allowed only if needed

---

## Regeneration Rules

When API changes:

1. regenerate client
2. do NOT edit generated files
3. update mappers if needed
4. update repositories if needed
5. test affected features

---

## What to Avoid

- direct API usage in UI
- exposing DTOs to UI
- mixing API logic with business logic
- duplicating mapping logic
- guessing backend behavior

---

## Summary

API integration must be:

- structured
- centralized
- type-safe
- cleanly mapped
- fully aligned with backend contract

All API usage must follow this document strictly.