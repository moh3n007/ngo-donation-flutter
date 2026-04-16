# Architecture

## Overview

This project follows **Clean Architecture with feature-first modular structure**.

For the exact folder layout, see `docs/folder-structure.md`. For the tech stack, see `docs/tech-stack.md`.

---

## Dependency direction (critical)

Dependencies must always flow inward:

```
presentation → domain ← data
```

- Presentation depends on domain
- Data depends on domain
- Domain depends on nothing

### Forbidden dependencies

- presentation → data (direct)
- domain → presentation
- domain → data
- UI calling API directly

---

## Layer responsibilities

### Presentation layer

Responsible for:
- UI (widgets and screens)
- State management (Riverpod providers)
- User interaction handling
- UI state (loading, error, empty, success)

Must NOT:
- contain business logic
- call API directly
- depend on DTOs

---

### Domain layer

Responsible for:
- Business logic
- Use cases (one responsibility each)
- Entities (immutable business objects)
- Repository interfaces (abstract contracts)

Must be:
- Pure Dart — no Flutter imports
- Free of external library dependencies

Must NOT:
- depend on data layer
- depend on API models
- depend on UI

---

### Data layer

Responsible for:
- API communication through data sources
- DTOs (data transfer objects)
- Mapping DTOs to/from domain entities
- Repository implementations

Must:
- Isolate the generated OpenAPI client
- Convert all API responses into domain models

---

## Domain layer design

### Entities

Represent core business objects. Must be immutable and independent of API or UI.

Examples: Donor, Donation, InventoryItem, AidRequest, Notification

### Use cases

Each user action maps to a dedicated use case.

Rules:
- One use case = one responsibility
- Must return domain models only
- Must not expose DTOs

Examples: RegisterUser, LoginUser, GetDonorProfile, CreateDonation, GetInventoryList

### Repository interfaces

Define abstract contracts for data access. Declared in domain, implemented in data.

```dart
abstract class DonationRepository {
  Future<List<Donation>> getDonations();
  Future<Donation> createDonation(...);
}
```

---

## Data layer design

### Data sources

Wrap the generated API client.

Responsibilities:
- Call API methods
- Handle raw responses
- Pass DTOs upward
- No business logic

### DTOs

Mirror API response shapes. May be generated or manually defined. Must never leak into domain or presentation.

### Mappers

Convert DTO ↔ Domain Entity. Must be explicit, centralized, and reusable.

### Repository implementations

Implement domain repository interfaces. Coordinate data sources, map DTOs to domain models, and handle errors.

---

## Presentation layer design

### State management

Use Riverpod providers to manage UI state, call use cases, and expose state to widgets.

### UI states

Every screen must handle: loading, success, empty, error. Do not create screens without handling all four states.

### Screens vs widgets

- Screens = full pages
- Widgets = reusable UI components

Keep them in separate files.

---

## Cross-cutting concerns

### Error handling

Centralize error mapping. Convert API errors into domain-level failures. UI must not deal with raw API errors.

### Pagination

Handle consistently at the repository/use case level. UI consumes paginated results.

### Authentication

Handle centrally via interceptors. Token injection and refresh logic must not be per-feature.

### Logging

Enabled in development, disabled or minimal in production.

---

## Feature boundaries

Each feature must:
- Define its own models, use cases, and providers
- Avoid cross-feature tight coupling

Shared, feature-independent logic belongs in `core/`.

---

## Anti-patterns to avoid

- Putting everything in core instead of feature folders
- Skipping the domain layer
- Calling API directly from UI
- Using DTOs inside widgets
- Mixing multiple features in one folder
- Creating shared repositories that break feature boundaries
- Adding business logic directly into providers instead of use cases
- Writing oversized providers with multiple responsibilities

---

## Scaling rules

When the app grows:
- Add new features under `features/`
- Do not expand existing features unnecessarily
- Keep domain independent and dependencies minimal

---

## Quick reference

If unsure where code belongs:

- Business logic → domain
- UI state → presentation
- API calls, DTOs, mapping → data
