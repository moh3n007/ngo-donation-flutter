# Folder Structure

## Overview

This document defines the exact folder structure of the project.

All code generation must strictly follow this structure.

Do not place files randomly.  
Do not mix layers.  
Do not break feature boundaries.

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

## app layer

```text
app/
  app.dart
  router.dart
  theme/
  localization/
```

### Responsibilities

- application bootstrap
- routing setup
- theme setup (light/dark)
- localization setup (EN/TR)

---

## core layer

```text
core/
  constants/
  error/
  network/
  storage/
  utils/
  widgets/
```

### Responsibilities

Reusable, feature-independent logic.

### core/constants/

- app constants
- API base URL keys
- static configuration values

### core/error/

- error models
- failure classes
- error mapping utilities

### core/network/

```text
network/
  client/
  interceptors/
```

- Dio configuration
- interceptors (auth, logging)
- base API setup

### core/storage/

- secure storage service
- shared preferences wrapper (if needed)

### core/utils/

- helper functions
- extensions

### core/widgets/

- reusable UI components
- buttons
- loaders
- empty states
- shared presentational widgets

---

## features layer

Each feature must follow the same internal structure.

```text
features/
  feature_name/
    data/
    domain/
    presentation/
```

---

## Feature structure details

### data layer

```text
data/
  datasources/
  dto/
  mappers/
  repositories/
```

#### datasources/

- API calls using generated client
- no business logic

#### dto/

- API models
- request/response objects
- may wrap or adapt generated models if needed

#### mappers/

- convert DTO ↔ domain entities

#### repositories/

- implement domain repository interfaces
- coordinate datasources
- map data to domain

---

### domain layer

```text
domain/
  entities/
  repositories/
  usecases/
```

#### entities/

- pure business models
- immutable

#### repositories/

- abstract repository contracts

#### usecases/

- one file per use case
- single responsibility

---

### presentation layer

```text
presentation/
  providers/
  screens/
  widgets/
  state/
```

#### providers/

- Riverpod providers
- connect UI to use cases

#### screens/

- full pages
- one screen per file (recommended)

#### widgets/

- reusable feature-specific UI components

#### state/

- state classes (Freezed)
- UI state models

---

## Generated API client

```text
lib/generated/api_client/
```

### Rules

- must contain OpenAPI generated code
- must not be edited manually
- must not be used directly outside data layer

---

## Tests structure

```text
test/
  features/
  core/
```

Example:

```text
test/
  features/
    auth/
    donation/
  core/
    utils/
```

---

## Naming conventions

### Files

- snake_case

Examples:

- donation_repository_impl.dart
- get_donations_usecase.dart
- donation_screen.dart

### Classes

- PascalCase

Examples:

- DonationRepository
- GetDonationsUseCase
- DonationScreen

### Variables

- camelCase

---

## Feature naming rules

Use singular, descriptive names:

- auth
- donor_profile
- donation
- inventory
- aid_request
- notifications

---

## Layer rules

### Forbidden

- presentation importing data layer
- domain importing data layer
- UI using DTOs
- API client used directly in UI
- business logic inside widgets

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

## Routing placement

- router.dart inside `app/`
- screen-level navigation handled in presentation

---

## Asset structure (optional)

```text
assets/
  images/
  icons/
```

---

## Localization files

```text
lib/app/localization/l10n/
  intl_en.arb
  intl_tr.arb
```

---

## Theme structure

```text
lib/app/theme/
  app_theme.dart
  light_theme.dart
  dark_theme.dart
```

---

## Scaling rules

When adding new features:

- create a new folder under `features/`
- follow the exact same structure
- do not mix with existing features

---

## What to avoid

- dumping files into core
- skipping domain layer
- mixing DTO and entity
- large unstructured folders
- multiple responsibilities in one file

---

## Summary

This structure ensures:

- clean separation
- feature isolation
- scalability
- maintainability
- predictable file locations

Cursor must strictly follow this structure when generating code.
