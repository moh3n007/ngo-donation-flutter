# Navigation Flow

## Overview

This document defines how navigation works across the application.

The app must follow a **clear, predictable, and guarded navigation flow** that respects authentication state, donor profile completion, and feature boundaries.

---

## High-level flow

The app flow is divided into three stages:

1. **Splash / Session Restore** — decide where to navigate
2. **Authentication Flow** — login or register
3. **Main App** — bottom navigation with feature tabs

---

## 1. Splash flow

### Purpose

Restore session and determine initial route.

### Flow

1. App starts
2. Load tokens from secure storage

### Outcomes

- No tokens → go to Auth Flow
- Tokens exist → attempt session restore
  - Restore succeeds → check donor profile
  - Restore fails → go to Auth Flow

---

## 2. Authentication flow

### Screens

- Login Screen
- Register Screen

### Rules

- User can switch between login and register
- No access to the main app from this flow
- After successful auth → proceed to profile check

---

## 3. Donor profile flow

### Purpose

Ensure the donor profile is completed before accessing the main app.

### Flow

1. Call GetDonorProfile
2. Profile exists → go to Main App
3. Profile missing → force profile creation

### Screens

- Create Profile Screen
- Edit Profile Screen (optional reuse)

### Rules

- User cannot skip this step
- Navigation to the main app is blocked until the profile is completed

---

## 4. Main app shell

### Structure

Bottom navigation with 5 tabs:

- **Home** — entry point, may show summary, quick actions, notifications preview
- **Aid Requests** — list with optional search/filter
- **Inventory** — list with search, filtering, and item detail navigation
- **Donations** — list with navigation to donation detail and create donation
- **Profile** — user information, edit profile, settings (theme, language, logout)

### Tab behavior

- Switching tabs should preserve state
- Each tab has its own navigation stack
- Back button pops within the current tab

---

## Sub-flows

### Donation flow

Entry points: Inventory tab, Donations tab, Home (optional)

1. Start donation
2. Fill form
3. Submit
4. Navigate to success or donation list

### Notification flow

Entry points: Home, AppBar, Profile

1. Open notifications list
2. View details (if needed)
3. Mark as read

---

## Route guarding

### Rule 1 — Authentication required

If the user is NOT authenticated, block all routes except login and register.

### Rule 2 — Profile completion required

If the profile is NOT completed, block all routes except profile creation.

### Rule 3 — Session validity

If the session becomes invalid, redirect to login and clear the navigation stack.

---

## Back navigation (Android)

- Inside a tab → pop the current screen
- At the root of a tab → switch to previous tab or exit app

---

## Implementation rules

- Centralize all routes in `router.dart` inside `app/`
- Do not hardcode navigation paths across widgets
- Use named routes or structured routing

---

## Error navigation

- Unauthorized → redirect to login
- Session expired → redirect to login
- Critical failure → show error screen

---

## What to avoid

- Skipping auth or profile enforcement checks
- Multiple uncontrolled navigation sources
- Deep nesting of routes
- Inconsistent back behavior across tabs
- Dead-end screens with no way back

---

## Deep linking

Not required for v1. Do not implement.
