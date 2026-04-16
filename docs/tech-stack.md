# Tech Stack

## Overview

This document defines the **mandatory technology stack** for the donor mobile application.

All implementations must follow this stack to ensure:

- consistency
- scalability
- maintainability
- compatibility with Clean Architecture

Do not introduce alternative libraries without strong justification.

---

## Core framework

### Flutter

- cross-platform mobile framework
- Android-first target
- must follow Flutter best practices
- avoid platform-specific hacks unless necessary

---

## Language

### Dart

- use null safety
- prefer strong typing
- avoid dynamic where possible

---

## Architecture

### Clean Architecture

- presentation layer
- domain layer
- data layer

### Feature-first structure

- each feature is isolated
- no cross-feature tight coupling

---

## State Management

### Riverpod (required)

Use:

- flutter_riverpod

Reasons:

- scalable for large applications
- compile-time safety
- testability
- no reliance on BuildContext
- supports dependency injection patterns

Rules:

- do not use Provider package
- do not use Bloc/Cubit
- do not use setState for business logic
- UI-only state can use simple local state if trivial

---

## Networking

### OpenAPI Generated Client (required)

- use OpenAPI Generator
- use generator: dart-dio
- do not write manual API clients

Rules:

- generated code must be isolated
- do not modify generated files
- wrap generated APIs in data sources

---

### HTTP Client

- Dio (used by generated client)

Responsibilities:

- interceptors
- logging (dev only)
- error handling

---

## Code Generation

### Required tools

- build_runner
- freezed
- json_serializable

---

### Freezed

Used for:

- immutable models
- union/sealed classes (states)
- equality and copyWith

Rules:

- use for domain models where beneficial
- use for state classes

---

### json_serializable

Used for:

- JSON parsing
- DTO serialization/deserialization

---

## Dependency Injection

### Approach

- Riverpod providers

Rules:

- no service locator (GetIt) unless absolutely needed
- dependencies must be explicit

---

## Local Storage

### Secure Storage (required)

- flutter_secure_storage

Used for:

- access token
- refresh token

Rules:

- do not store tokens in plain storage
- do not expose tokens outside data layer

---

### Optional lightweight storage

If needed:

- SharedPreferences

Used for:

- non-sensitive data (theme, language)

Do NOT use for:

- tokens
- sensitive user data

---

## Localization

### Flutter gen_l10n (required)

- built-in Flutter localization system

Supported languages:

- English (EN)
- Turkish (TR)

Rules:

- do not hardcode strings in widgets
- all user-facing text must be localizable

---

## Theming

### Material 3 (required)

- use Flutter Material 3 design system

Must support:

- light theme
- dark theme

Rules:

- define centralized theme
- avoid inline styling everywhere

---

## Navigation

### Flutter routing (Navigator 2 or simple structured routing)

Rules:

- must support guarded routes
- must support auth flow + main app shell
- must support bottom navigation structure

---

## Image Handling

### Network Images

Use:

- Image.network or equivalent wrapper

Must include:

- loading placeholder
- error fallback
- optional caching

---

## Notifications

### In-app notifications only

- no push notifications in v1
- use polling strategy

---

## Testing

### Required

- unit tests
- widget tests

---

### Tools

- flutter_test
- mocktail or mockito (choose one)

Rules:

- domain layer must be easily testable
- repositories must be mockable

---

## Linting & Code Quality

### Recommended

- flutter_lints

Rules:

- do not ignore lints without reason
- keep code clean and consistent

---

## Build Tools

### build_runner

Used for:

- generating code (freezed, json_serializable)

Rules:

- always run after model changes
- do not manually edit generated files

---

## Environment Configuration

### Basic setup

- base API URL
- environment flags (dev/prod)

Rules:

- do not hardcode environment values inside features

---

## Logging

### Development

- enable API logging
- enable debug logs

### Production

- minimize logs
- avoid sensitive data logging

---

## Error Handling

### Strategy

- map API errors to domain errors
- UI must not depend on raw API error formats

---

## Forbidden technologies

Do NOT use:

- Bloc / Cubit
- Provider package
- GetIt (unless justified)
- manual API client implementations
- storing tokens in SharedPreferences
- direct API calls from UI
- tightly coupled UI logic

---

## Future considerations (not for v1)

These may be added later but should not be implemented now:

- push notifications (Firebase)
- offline-first database (Hive/Isar)
- analytics (Firebase Analytics)
- crash reporting (Crashlytics)

---

## Summary

This stack ensures:

- scalable architecture
- strong typing
- maintainable codebase
- clear separation of concerns
- safe API integration
- testability

All code must strictly follow this stack.