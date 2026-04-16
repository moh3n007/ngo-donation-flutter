# Features

## Overview

This document defines all features of the donor mobile application for v1.

Each feature must follow Clean Architecture with feature-first structure as defined in `docs/architecture.md`.

**UI and forms:** screens with user input must apply **client-side validation before backend calls** and stay visually consistent with the **login / register** patterns (theme, fields, feedback). See `docs/ui-ux-rules.md`.

---

## Feature list (v1)

1. Auth
2. Donor Profile
3. App Shell (Navigation)
4. Aid Requests
5. Inventory
6. Donation
7. Notifications
8. Settings / Profile Management

---

# 1. Auth

**Purpose:** Handle user authentication.

**Scope:** register, login, refresh token, logout, session restore

**Use cases:** RegisterUser, LoginUser, RefreshSession, LogoutUser, RestoreSession

**Notes:**
- Everything requires authentication — no guest mode
- Tokens must be stored securely

---

# 2. Donor Profile

**Purpose:** Manage donor identity.

**Scope:** create donor profile, fetch profile, update profile

**Use cases:** CreateDonorProfile, GetDonorProfile, UpdateDonorProfile

**Rules:**
- Must be completed immediately after authentication
- User cannot access the main app without a completed profile

---

# 3. App Shell

**Purpose:** Provide main app structure and navigation.

**Scope:** splash screen, auth flow routing, bottom navigation

**Main sections:** Home, Aid Requests, Inventory, Donations, Profile

---

# 4. Aid Requests

**Purpose:** Display existing aid requests for donor motivation.

**Scope:** list aid requests, search/filter

**Use cases:** GetAidRequests

**Notes:**
- Read-only feature — no create/update/delete
- Exists to help donors understand current needs

---

# 5. Inventory

**Purpose:** Allow donors to explore available items.

**Scope:** list items, search, filter, view item details

**Use cases:** GetInventoryList, GetInventoryDetails

**Notes:**
- Read-only — used to support in-kind donation selection

---

# 6. Donation

**Purpose:** Enable donation creation and tracking.

**Scope:** create donation, list donations, view details, delete donation (if allowed)

**Types:** cash donation, in-kind donation

**Use cases:** CreateDonation, GetDonations, GetDonationDetails, DeleteDonation, DonationsSummary

**Rules:**
- Deletion only allowed when backend permits (e.g. pending status)
- Backend is the source of truth for all donation rules

---

# 7. Notifications

**Purpose:** Provide in-app notifications.

**Scope:** list notifications, view details, mark as read

**Use cases:** GetNotifications, GetNotificationDetails, MarkNotificationAsRead

**Notes:**
- Polling-based updates — no push notifications in v1

---

# 8. Settings / Profile

**Purpose:** Allow user to manage preferences and account.

**Scope:** view profile, update profile, change language, change theme, logout

---

## Feature relationships

- Auth → required for all features
- Donor Profile → required before App Shell access
- Donation depends on Inventory (for in-kind) and Auth
- Notifications depend on Auth

---

## What NOT to build

- Staff or admin features
- Aid request management (create/edit/delete)
- Inventory management (create/edit/delete)
- Push notifications
- File/image uploads
- Offline sync
