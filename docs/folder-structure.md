# Folder Structure

## Overview

This document defines the exact folder structure of the project. All code generation must strictly follow this layout.

For layer responsibilities and dependency rules, see `docs/architecture.md`.

---

## Root structure

```text
project_root/
  lib/
  docs/
  test/
  pubspec.yaml
```

---

## lib structure

```text
lib/
  main.dart
  app/
  core/
  features/
  generated/
```

---

## app/

```text
app/
  app.dart
  router.dart
  theme/
    app_theme.dart
    light_theme.dart
    dark_theme.dart
  localization/
    l10n/
      intl_en.arb
      intl_tr.arb
```

Responsibilities: application bootstrap, routing, theme setup (light/dark), localization setup (EN/TR).

---

## core/

```text
core/
  constants/
  error/
  network/
    client/
    interceptors/
  storage/
  utils/
  widgets/
```

Contains reusable, feature-independent logic:

- **constants/** — app constants, API base URL keys, static configuration
- **error/** — error models, failure classes, error mapping utilities
- **network/** — Dio configuration, interceptors (auth, logging), base API setup
- **storage/** — secure storage service, shared preferences wrapper (if needed)
- **utils/** — helper functions, extensions
- **widgets/** — reusable UI components (buttons, loaders, empty states)

---

## features/

Each feature follows the same internal structure:

```text
features/
  feature_name/
    data/
      datasources/
      dto/
      mappers/
      repositories/
    domain/
      entities/
      repositories/
      usecases/
    presentation/
      providers/
      screens/
      widgets/
      state/
```

### data/
- **datasources/** — API calls using generated client, no business logic
- **dto/** — API request/response models, may wrap generated models
- **mappers/** — convert DTO ↔ domain entities
- **repositories/** — implement domain repository interfaces

### domain/
- **entities/** — pure, immutable business models
- **repositories/** — abstract repository contracts
- **usecases/** — one file per use case, single responsibility

### presentation/
- **providers/** — Riverpod providers connecting UI to use cases
- **screens/** — full pages, one screen per file recommended
- **widgets/** — reusable feature-specific UI components
- **state/** — state classes (Freezed), UI state models

---

## generated/

```text
lib/generated/api_client/
```

Rules:
- Contains OpenAPI generated code only
- Must not be edited manually
- Must not be used directly outside the data layer

---

## test/

```text
test/
  features/
    auth/
    donation/
  core/
    utils/
```

Mirrors the feature structure under `lib/`.

---

## Naming conventions

### Files — snake_case

- `donation_repository_impl.dart`
- `get_donations_usecase.dart`
- `donation_screen.dart`

### Classes — PascalCase

- `DonationRepository`
- `GetDonationsUseCase`
- `DonationScreen`

### Variables — camelCase

### Feature folders — singular, descriptive

- `auth`, `donor_profile`, `donation`, `inventory`, `aid_request`, `notifications`

---

## Example feature (donation)

```text
features/
  donation/
    data/
      datasources/
        donation_remote_datasource.dart
      dto/
      mappers/
      repositories/
        donation_repository_impl.dart
    domain/
      entities/
        donation.dart
      repositories/
        donation_repository.dart
      usecases/
        create_donation.dart
        get_donations.dart
    presentation/
      providers/
        donation_providers.dart
      screens/
        donation_list_screen.dart
        donation_detail_screen.dart
        create_donation_screen.dart
      widgets/
      state/
```

---

## Asset structure (optional)

```text
assets/
  images/
  icons/
```

---

## Scaling rules

When adding new features:
- Create a new folder under `features/`
- Follow the exact same internal structure
- Do not mix with existing features

---

## What to avoid

- Dumping unrelated files into `core/`
- Mixing DTO and entity models in the same location
- Large unstructured folders
- Multiple responsibilities in one file
- Skipping domain layer for "simple" features
