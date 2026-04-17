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

Mapping: 

- Individual = 1
- Corporate = 2

---

## DonationType

Description: type of donation

Mapping: 

- Cash = 1
- InKind = 2

---

## DonationStatus

Description: status of donation

Mapping: 

- Pending = 1
- Verified = 2
- Rejected = 3

---

## AidRequestStatus

Description: status of aid request

Mapping: 

- Pending = 1
- Approved = 2
- Rejected = 3
- Fulfilled = 4

---

## NotificationType

Description: notification category

Mapping: 

- Pending = 1
- Approved = 2
- Rejected = 3
- Fulfilled = 4

---

## NotificationMessageType

Description: type of notification message

Mapping: 

- NewDonorRegistration = 1
- WelcomeDonorAccount = 2
- UserPromotedToStaff = 3
- StaffRoleGrantedToUser = 4
- NewDonationSubmitted = 10
- DonationVerified = 11
- DonationRejected = 12
- AidRequestCreated = 20
- AidRequestApproved = 21
- DistributionAssigned = 22
- AidRequestRejected = 23
- DistributionDelivered = 30

---

## NotificationMessageType — `data` field

The `NotificationDto.data` string is **type-specific**. The app formats it in
`lib/features/notifications/presentation/notification_data_formatter.dart`.
Extend that module when new payload shapes are confirmed.

| Message type | Expected `data` (initial) |
|--------------|-------------------------|
| 11 DonationVerified | Donation payload: JSON with optional `donationType` / `type` / `donation_type` (1 cash, 2 in-kind), `amount`, `currency`, `donationId` / `id`, `trackingCode` / `tracking`; or a single digit `1`/`2` for donation type only. |
| 12 DonationRejected | Same as 11. |
| Others | Shown as plain text until a formatter exists. |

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
