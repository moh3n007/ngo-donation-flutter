# Architecture

## Overview

This project follows **Clean Architecture with feature-first modular structure**.

The goal is to achieve:

- strong separation of concerns
- high testability
- scalability for future features
- maintainability over time
- independence from external frameworks and generated code

---

## High-level structure

The app is divided into:

- presentation layer
- domain layer
- data layer

Each feature must follow this structure independently.

---

## Dependency direction (very important)

Dependencies must always flow inward:

presentation → domain → data

- presentation depends on domain
- data depends on domain
- domain depends on nothing

### Forbidden

- presentation → data (direct)
- domain → presentation
- domain → data
- UI calling API directly

---

## Feature-first organization

Each feature must be self-contained.

Example:

lib/
  features/
    auth/
    donor_profile/
    donation/
    inventory/
    aid_request/
    notifications/

Each feature contains its own layers.

---

## Layer responsibilities

### 1) Presentation layer

Responsible for:

- UI (widgets/screens)
- state management (Riverpod)
- user interaction
- UI state (loading, error, empty)

Must NOT:

- contain business logic
- call API directly
- depend on DTOs from API

---

### 2) Domain layer

Responsible for:

- business logic
- use cases
- entities
- repository interfaces

Must:

- be pure Dart
- have no Flutter dependency
- have no external library dependency

Must NOT:

- depend on data layer
- depend on API models
- depend on UI

---

### 3) Data layer

Responsible for:

- API communication
- DTOs (data transfer objects)
- mapping DTO → domain entities
- repository implementations

Must:

- isolate generated OpenAPI client
- convert API responses into domain models

---

## Folder structure (conceptual)

lib/
  core/
  features/
    feature_name/
      data/
      domain/
      presentation/

Each layer has its own responsibility and must not leak into others.

Exact structure is defined in docs/folder-structure.md.

---

## Domain layer design

### Entities

- represent core business objects
- must be immutable
- must not depend on API or UI

Example:
- Donor
- Donation
- InventoryItem
- AidRequest
- Notification

---

### Use cases

Each action in the app must be represented as a use case.

Examples:

- RegisterUser
- LoginUser
- GetDonorProfile
- CreateDonation
- GetInventoryList
- GetNotifications

Rules:

- one use case = one responsibility
- must return domain models
- must not expose DTOs

---

### Repository interfaces

Define contracts for data access.

Example:

abstract class DonationRepository {
  Future<List<Donation>> getDonations();
  Future<Donation> createDonation(...);
}

- defined in domain
- implemented in data layer

---

## Data layer design

### Generated API client

- must be placed in a dedicated folder
- must never be edited manually
- must not be used directly by UI or domain

---

### Data sources

Wrap generated API client.

Example:

RemoteDataSource

Responsibilities:

- call API methods
- handle raw responses
- pass DTOs upward

---

### DTOs

- mirror API responses
- may be generated or manually defined
- must not leak into domain or presentation

---

### Mappers

Convert:

DTO ↔ Domain Entity

Must be:

- explicit
- centralized
- reusable

---

### Repository implementations

Implement domain repository interfaces.

Responsibilities:

- coordinate data sources
- map DTOs to domain
- handle errors

---

## Presentation layer design

### State management

Use Riverpod.

Responsibilities:

- manage UI state
- call use cases
- expose state to UI

---

### UI states

Each screen must handle:

- loading
- success
- empty
- error

Do not create UI without handling these states.

---

### Screens vs widgets

- screens = full pages
- widgets = reusable UI components

Keep them separate.

---

## Cross-cutting concerns

### Error handling

- centralize error mapping
- convert API errors into domain-level failures
- UI must not deal with raw API errors

---

### Pagination

- must be consistent across features
- handled at repository/use case level
- UI consumes paginated results

---

### Authentication

- handled centrally
- token injection via interceptor
- refresh logic centralized (not per feature)

---

### Logging

- enabled in development
- disabled or minimal in production

---

## Feature boundaries

Each feature must:

- define its own models
- define its own use cases
- define its own providers
- avoid cross-feature tight coupling

Shared logic goes to:

core/

---

## Core module

Contains reusable, feature-independent logic:

- network config
- interceptors
- base classes
- common widgets
- error models
- constants

---

## Anti-patterns to avoid

- putting everything in core
- skipping domain layer
- calling API directly from UI
- using DTOs inside widgets
- mixing multiple features in one folder
- creating shared repositories that break feature boundaries
- adding business logic into providers without use cases
- writing huge providers handling multiple responsibilities

---

## Scaling rules

When the app grows:

- add new features under features/
- do not expand existing features unnecessarily
- keep domain independent
- keep dependencies minimal

---

## Testing alignment

Architecture must support:

- unit testing domain layer easily
- mocking repositories
- testing presentation layer without real API

---

## Summary

This architecture enforces:

- separation of concerns
- scalability
- maintainability
- testability
- API independence

Every piece of code must respect its layer responsibility.

If unsure where code belongs:

- business logic → domain
- UI state → presentation
- API/DTO/mapping → data