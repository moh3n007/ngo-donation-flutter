# Enum Mapping

## Overview

This document is used to define the **business meaning of enums** provided by the backend.

The OpenAPI specification includes numeric enums without clear labels.

This file must be manually maintained to map those values to meaningful names.

---

## IMPORTANT RULES

- Do NOT guess enum meanings in code
- Always refer to this file when working with enums
- If mapping is missing → treat values safely and leave TODO
- UI must not display raw numeric enum values

---

## DonorType

Description: type of donor

Mapping:

- TODO

---

## DonationType

Description: type of donation

Mapping:

- TODO

---

## DonationStatus

Description: status of donation

Mapping:

- TODO

---

## AidRequestStatus

Description: status of aid request

Mapping:

- TODO

---

## NotificationType

Description: notification category

Mapping:

- TODO

---

## NotificationMessageType

Description: type of notification message

Mapping:

- TODO

---

## Rules for Usage

### In Domain Layer

- represent enums as strongly typed models
- do not expose raw integers

---

### In Data Layer

- map numeric values → enum types
- handle unknown values safely

---

### In UI

- use human-readable labels
- never show raw enum values

---

## Unknown Values Handling

If backend returns unknown value:

- fallback to "Unknown"
- do not crash app
- log for debugging (dev only)

---

## Example (Future)

Example mapping:

DonationStatus:

- 1 → Pending
- 2 → Approved
- 3 → Rejected

(This is just an example — replace with real values)

---

## Maintenance

- update this file when backend clarifies enums
- keep mappings consistent across app
- review after API changes

---

## Summary

This file ensures:

- correct business understanding
- safe enum handling
- consistent UI representation