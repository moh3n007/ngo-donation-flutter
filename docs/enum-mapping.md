# Enum Mapping

## Overview

This document defines the **business meaning of enums** provided by the backend.

The OpenAPI specification includes numeric enums without clear labels. This file must be manually maintained to map those values to meaningful names.

---

## Rules

- Do NOT guess enum meanings in code
- Always refer to this file when working with enums
- If a mapping is missing, treat values safely and leave a TODO
- UI must never display raw numeric enum values

---

## DonorType

Description: type of donor

Mapping: TODO

---

## DonationType

Description: type of donation

Mapping: TODO

---

## DonationStatus

Description: status of donation

Mapping: TODO

---

## AidRequestStatus

Description: status of aid request

Mapping: TODO

---

## NotificationType

Description: notification category

Mapping: TODO

---

## NotificationMessageType

Description: type of notification message

Mapping: TODO

---

## Usage rules by layer

### Domain layer
- Represent enums as strongly typed models
- Never expose raw integers

### Data layer
- Map numeric values to enum types
- Handle unknown values safely (fallback to "Unknown")

### UI layer
- Use human-readable labels only
- Never display raw enum values

---

## Unknown value handling

If the backend returns an unrecognized enum value:
- Fall back to "Unknown"
- Do not crash the app
- Log the unknown value for debugging (development only)

---

## Example (illustrative)

```
DonationStatus:
  1 → Pending
  2 → Approved
  3 → Rejected
```

This is an example format — replace with real values when confirmed by the backend team.

---

## Maintenance

- Update this file when the backend team clarifies enum meanings
- Keep mappings consistent across the entire app
- Review after every API change or regeneration
