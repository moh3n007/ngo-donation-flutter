# Features

## Overview

This document defines all features of the donor mobile application for version 1 (v1).

Each feature must follow:

- Clean Architecture
- feature-first structure
- strict separation of layers

No feature should violate donor-only boundaries.

---

## Feature List (v1)

The application consists of the following features:

1. Auth
2. Donor Profile
3. App Shell (Navigation)
4. Aid Requests
5. Inventory
6. Donation
7. Notifications
8. Settings / Profile Management

---

# 1. Auth Feature

## Purpose

Handle user authentication.

## Scope

- register
- login
- refresh token
- logout
- session restore

## Use Cases

- RegisterUser
- LoginUser
- RefreshSession
- LogoutUser
- RestoreSession

## Notes

- everything requires authentication
- no guest mode
- tokens must be securely stored

---

# 2. Donor Profile Feature

## Purpose

Manage donor identity.

## Scope

- create donor profile
- fetch profile
- update profile

## Use Cases

- CreateDonorProfile
- GetDonorProfile
- UpdateDonorProfile

## Rules

- must be completed after authentication
- user cannot access main app without it

---

# 3. App Shell Feature

## Purpose

Provide main app structure and navigation.

## Scope

- splash screen
- auth flow routing
- bottom navigation

## Main Sections

- Home
- Aid Requests
- Inventory
- Donations
- Profile

---

# 4. Aid Requests Feature

## Purpose

Display existing aid requests.

## Scope

- list aid requests
- search/filter aid requests

## Use Cases

- GetAidRequests

## Notes

- read-only feature
- used for donor motivation
- no create/update/delete

---

# 5. Inventory Feature

## Purpose

Allow users to explore available items.

## Scope

- list inventory items
- search inventory
- filter inventory
- view item details

## Use Cases

- GetInventoryList
- GetInventoryDetails

## Notes

- read-only
- used for in-kind donation

---

# 6. Donation Feature

## Purpose

Enable donation creation and tracking.

## Scope

- create donation
- list donations
- view donation details
- delete donation (if allowed)

## Types

- cash donation
- in-kind donation

## Use Cases

- CreateDonation
- GetDonations
- GetDonationDetails
- DeleteDonation
- DonationsSummary

## Rules

- deletion only allowed when backend permits (e.g. pending)
- backend is source of truth

---

# 7. Notifications Feature

## Purpose

Provide in-app notifications.

## Scope

- list notifications
- view notification details
- mark as read

## Use Cases

- GetNotifications
- GetNotificationDetails
- MarkNotificationAsRead

## Notes

- polling-based updates
- no push notifications

---

# 8. Settings / Profile Feature

## Purpose

Allow user to manage preferences.

## Scope

- view profile
- update profile
- change language
- change theme
- logout

---

## Feature Relationships

- Auth → required for all features
- Donor Profile → required before App Shell
- Donation depends on:
  - Inventory (for in-kind)
  - Auth
- Notifications depend on Auth

---

## Feature Rules

- each feature must be isolated
- no shared business logic across features unless placed in core
- each feature must have:
  - domain layer
  - data layer
  - presentation layer

---

## What NOT to build

Do not implement:

- staff features
- admin features
- aid request management
- inventory management
- push notifications
- uploads
- offline sync

---

## Summary

This feature set defines the full v1 scope of the application.

Cursor must implement features one by one, following the roadmap and architecture.