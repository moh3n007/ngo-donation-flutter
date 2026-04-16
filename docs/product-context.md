# Product Context

## Product summary

This project is a **Flutter mobile application for donor-only users** of the NGO Donation system.

It is a **fresh new app**, built from scratch, and focused only on the donor experience.

The app allows donors to:

- register
- log in
- create their donor profile
- browse aid requests
- search inventory items
- create donations
- view their donations
- delete eligible donations
- view in-app notifications
- manage their profile

This app is **Android-first** and must be built with a structure that is scalable and production-ready.

---

## Product goal

The main goal of the app is to give donor users a simple, trustworthy, and structured way to:

1. join the system
2. complete their donor identity
3. understand current needs through aid requests
4. explore available inventory items
5. create cash or in-kind donations
6. track their activity and stay informed through notifications

---

## Primary user

### Donor user

This app is only for authenticated donor users.

A donor user can:

- create an account
- log in
- create a donor profile
- update their donor profile
- view aid requests
- search inventory
- create donations
- view donation history
- open donation details
- delete a donation when backend allows it
- view notifications
- mark notifications as read
- use the app in English or Turkish
- use light mode or dark mode

---

## Explicit non-users

The following users are out of scope for this mobile app:

- staff
- admin
- moderators
- operators
- anonymous public users

Do not generate features, routes, permissions, UI, or logic for them.

---

## Authentication boundary

Everything requires login.

There is **no guest mode**.

Users must authenticate before accessing any core feature, including:

- aid requests
- inventory
- donations
- notifications
- profile

---

## Profile completion rule

After a user authenticates, they must create their donor profile before entering the main application experience.

This is a required business flow.

If the profile does not exist yet, or the app determines it is not completed based on defined rules, the app must route the user into the donor profile completion flow before showing the main app shell.

---

## Donation domain summary

The app supports two donation categories at the product level:

- cash donation
- in-kind donation

The app must not invent rules beyond what the backend supports.

Backend validation remains the final authority.

Example:
- donation deletion is allowed only when backend validation allows it
- current known rule: only pending donations can be deleted

The UI may reflect this conservatively, but the backend remains the source of truth.

---

## Aid request role in the product

Aid requests are visible to donor users mainly to:

- understand current needs
- increase motivation
- guide donation decisions

This app is not an aid-request management tool.
Donors do not create or manage aid requests.

They only browse them.

---

## Inventory role in the product

Inventory is visible to donor users so they can:

- search for existing items
- understand item categories
- choose inventory-linked in-kind donations

This app is not an inventory management tool.
Donors do not create, edit, or manage inventory items.

They only browse and use them in donation flows where supported.

---

## Notifications role in the product

Notifications are in-app only.

The notification system in this app must:

- list notifications
- show read/unread state
- allow reading details when supported
- allow mark-as-read behavior when supported
- support polling-based refresh

This app does not require push notifications in v1.

---

## Platform scope

### Current priority
- Android-first

### Future possibility
- iOS may be added later, but it is not the current optimization target

Implementation should still avoid Android-only hacks unless truly necessary.

---

## Localization scope

Localization is required from the beginning.

Supported languages for v1:

- English
- Turkish

Do not hardcode user-facing strings directly into feature widgets when avoidable.

---

## Theme scope

The app must support:

- light theme
- dark theme

Theme implementation should be part of the product foundation, not added later as an afterthought.

---

## UX expectations

The product should feel:

- simple
- trustworthy
- clean
- donor-friendly
- calm
- easy to understand
- scalable for future growth

The experience should avoid unnecessary complexity.
It should guide the donor clearly through core tasks.

---

## Navigation expectations

The app should be structured as a bottom-navigation application after authentication and profile completion.

Expected main areas:

- Home
- Aid Requests
- Inventory
- Donations
- Profile

Notifications may be exposed from home, app bar actions, profile, or another defined location depending on the final navigation document.

---

## Session expectations

The app must keep users logged in using refresh token flow.

Expected behavior:

- restore session on app launch
- refresh expired access tokens through centralized auth flow
- securely persist sensitive tokens
- redirect to auth flow if session restoration fails

---

## Offline expectations

Offline-first support is not required.

The app may cache minimal data only where technically useful, but full offline behavior is out of scope.

Do not generate offline sync, conflict resolution, or offline mutation queues.

---

## Upload expectations

The app does not support:

- file upload
- image upload

Do not generate upload flows, media pickers, or storage upload logic.

---

## Product principles

### 1. Donor-only clarity
The app must stay tightly focused on the donor journey.

### 2. Backend truth
The backend contract defines what is possible.

### 3. Guided onboarding
The path from registration to donor profile completion to donation action should be smooth and obvious.

### 4. Scalable simplicity
The UI should remain simple, but the architecture must be scalable.

### 5. Production-minded quality
This is not a prototype-only app.
Code and structure must support long-term growth.

---

## Known backend-driven areas requiring caution

Some enum meanings are not fully described in the OpenAPI contract itself.

These must be handled carefully for:

- donor type
- donation type
- donation status
- aid request status
- notification type
- notification message type

If meanings are not mapped in `docs/enum-mapping.md`, do not guess them.

---

## Core user journey

### Journey 1 — New donor onboarding
1. User opens app
2. User registers or logs in
3. User enters authenticated state
4. App checks donor profile
5. User completes donor profile
6. User enters main app shell

### Journey 2 — Motivation to donation
1. User opens aid requests
2. User sees current needs
3. User explores inventory if needed
4. User starts donation
5. User submits donation
6. User tracks donation later

### Journey 3 — Returning donor
1. User opens app
2. Session restores automatically
3. User lands in main shell
4. User checks notifications, donations, or profile

---

## V1 feature list

### Must-have
- register
- login
- refresh session
- logout
- create donor profile
- view donor profile
- update donor profile
- browse aid requests
- browse/search inventory
- create cash donation
- create in-kind donation
- view donation list
- view donation details
- delete eligible donation
- list notifications
- read notification details if supported
- mark notification as read
- EN/TR localization
- light/dark theme

### Must-not-have in v1
- staff/admin dashboards
- donor chat
- push notifications
- uploads
- offline mutation flows
- invented backend features
- guessed enum semantics

---

## Success definition for the product

The product is successful when a donor can:

- create an account
- stay logged in
- complete profile setup
- understand ongoing needs
- find relevant items
- make a donation confidently
- review past donations
- receive in-app updates
- use the app comfortably in EN or TR
- use the app in light or dark mode

while the codebase stays clean, modular, testable, and ready for future expansion.