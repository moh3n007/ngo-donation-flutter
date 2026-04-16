# Tech Stack

## Overview

This document defines the **mandatory technology stack** for the donor mobile application.

Do not introduce alternative libraries without strong justification.

For architecture rules, see `docs/architecture.md`. For folder layout, see `docs/folder-structure.md`.

---

## Core framework

- **Flutter** — cross-platform mobile framework, Android-first target
- **Dart** — null safety enabled, strong typing preferred, avoid `dynamic`

---

## State management

### Riverpod (required)

Package: `flutter_riverpod`

Why Riverpod:

- scalable for large applications
- compile-time safety
- testable without BuildContext
- supports dependency injection naturally

Forbidden alternatives:

- Provider package
- Bloc / Cubit
- setState for business logic (trivial UI-only state is acceptable)

---

## Networking

### OpenAPI Generated Client (required)

- Generator: OpenAPI Generator with `dart-dio`
- HTTP client: Dio (provided by generated client)
- Manual API client implementations are forbidden

For generation details, see `docs/openapi-regeneration.md`.

---

## Code generation

Required tools:

- **build_runner** — code generation runner
- **freezed** — immutable models, union/sealed classes, equality, copyWith
- **json_serializable** — JSON parsing and DTO serialization

Always run `build_runner` after model changes. Never manually edit generated files.

---

## Dependency injection

Use Riverpod providers for all dependency wiring. Avoid service locators (GetIt) unless absolutely justified.

---

## Local storage

### Secure storage (required)

Package: `flutter_secure_storage`

Used for: access token, refresh token

Rules:
- Never store tokens in plain storage (SharedPreferences)
- Never expose tokens outside the data layer

### Lightweight storage (optional)

Package: `SharedPreferences`

Used for: non-sensitive preferences (theme, language selection)

---

## Localization

### Flutter gen_l10n (required)

Supported languages: English (EN), Turkish (TR)

Rules:
- Do not hardcode user-facing strings in widgets
- All text must be localizable

---

## Theming

### Material 3 (required)

Must support light and dark themes.

Rules:
- Define themes centrally
- Avoid inline styling

---

## Navigation

Use Navigator 2 or structured routing.

Must support:
- guarded routes (auth, profile completion)
- auth flow and main app shell
- bottom navigation structure

---

## Image handling

Use `Image.network` or an equivalent wrapper with:
- loading placeholder
- error fallback
- optional caching

---

## Testing tools

- `flutter_test`
- `mocktail` or `mockito` (choose one, stay consistent)

For testing rules and structure, see `docs/testing-guidelines.md`.

---

## Linting

Package: `flutter_lints`

Do not ignore lint warnings without documented justification.

---

## Environment configuration

- Base API URL and environment flags (dev/prod) must be centralized
- Never hardcode environment values inside feature code

---

## Forbidden technologies

- Bloc / Cubit
- Provider package
- GetIt (unless justified)
- Manual API client implementations
- Storing tokens in SharedPreferences
- Direct API calls from UI

---

## Future considerations (not for v1)

- Push notifications (Firebase)
- Offline-first database (Hive/Isar)
- Analytics (Firebase Analytics)
- Crash reporting (Crashlytics)
