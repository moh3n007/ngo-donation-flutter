# Product Context

## Product goal

Provide donor users with a simple, trustworthy, and structured way to:

1. Join the system and complete their donor identity
2. Understand current needs through aid requests
3. Explore available inventory items
4. Create cash or in-kind donations
5. Track their activity and stay informed through notifications

---

## Donation domain

The app supports two donation categories:

- cash donation
- in-kind donation

The app must not invent rules beyond what the backend supports. Backend validation remains the final authority.

Example: donation deletion is allowed only when backend validation permits it. The current known rule is that only pending donations can be deleted. The UI may reflect this conservatively, but the backend remains the source of truth.

---

## Aid request role

Aid requests exist to help donors:

- understand current needs
- increase motivation
- guide donation decisions

Donors only browse aid requests. This app is not an aid-request management tool.

---

## Inventory role

Inventory exists to help donors:

- search for existing items
- understand item categories
- choose inventory-linked in-kind donations

Donors only browse and reference inventory items. This app is not an inventory management tool.

---

## Notifications role

Notifications are in-app only and must support:

- listing with read/unread state
- detail view when supported
- mark-as-read behavior
- polling-based refresh

Push notifications are not required in v1.

---

## UX expectations

The product should feel simple, trustworthy, clean, calm, and easy to understand. It should guide the donor clearly through core tasks without unnecessary complexity.

---

## Core user journeys

### Journey 1 — New donor onboarding
1. User opens app
2. User registers or logs in
3. App checks donor profile
4. User completes donor profile
5. User enters main app shell

### Journey 2 — Motivation to donation
1. User browses aid requests to see current needs
2. User explores inventory if needed
3. User creates a donation
4. User tracks donation later

### Journey 3 — Returning donor
1. User opens app
2. Session restores automatically
3. User lands in main shell
4. User checks notifications, donations, or profile

---

## Product principles

1. **Donor-only clarity** — Stay tightly focused on the donor journey.
2. **Backend truth** — The backend contract defines what is possible.
3. **Guided onboarding** — The path from registration to profile completion to donation should be smooth and obvious.
4. **Scalable simplicity** — The UI should remain simple, but the architecture must be scalable.
5. **Production-minded quality** — Code and structure must support long-term growth.

---

## Known backend-driven areas requiring caution

Some enum meanings are not fully described in the OpenAPI contract. These must be handled carefully for:

- donor type
- donation type
- donation status
- aid request status
- notification type
- notification message type

If meanings are not mapped in `docs/enum-mapping.md`, do not guess them.
