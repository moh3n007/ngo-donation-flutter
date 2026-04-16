# Navigation Flow

## Overview

This document defines how navigation works across the application.

The app must follow a **clear, predictable, and guarded navigation flow**.

Navigation must respect:

- authentication state
- donor profile completion
- feature boundaries

---

## High-Level Flow

The app flow is divided into 3 main stages:

1. Splash / Session Restore
2. Authentication Flow
3. Main App (Bottom Navigation)

---

## 1. Splash Flow

### Purpose

- restore session
- decide where to navigate

### Flow

1. App starts
2. Load tokens from secure storage

### Outcomes

- No tokens → go to Auth Flow
- Tokens exist → attempt session restore

### After Restore

- If restore fails → Auth Flow
- If restore succeeds → check donor profile

---

## 2. Authentication Flow

### Screens

- Login Screen
- Register Screen

### Rules

- user can switch between login/register
- no access to main app from here
- after success → go to profile check

---

## 3. Donor Profile Flow

### Purpose

Ensure donor profile is completed.

### Flow

1. Call GetDonorProfile
2. If profile exists → go to Main App
3. If profile missing → force profile creation

### Screens

- Create Profile Screen
- Edit Profile Screen (optional reuse)

### Rules

- user cannot skip this step
- block navigation to main app until completed

---

## 4. Main App Shell

### Structure

Bottom Navigation with 5 tabs:

- Home
- Aid Requests
- Inventory
- Donations
- Profile

---

## Navigation Rules

- switching tabs should preserve state
- each tab has its own navigation stack
- back button should behave naturally per tab

---

## Tab Details

### Home

- entry point after login
- may show summary, quick actions, notifications preview

---

### Aid Requests

- list of aid requests
- optional search/filter

---

### Inventory

- list of items
- search and filtering
- item detail navigation

---

### Donations

- list of user donations
- navigate to:
  - donation detail
  - create donation

---

### Profile

- user information
- edit profile
- settings (theme, language, logout)

---

## Sub-Flows

### Donation Flow

From:

- Inventory
- Donations tab
- Home (optional)

Flow:

1. Start donation
2. Fill form
3. Submit
4. Navigate to success / list

---

### Notification Flow

Access from:

- Home
- AppBar
- Profile

Flow:

1. Open notifications list
2. View details (if needed)
3. Mark as read

---

## Route Guarding

### Rule 1: Authentication

If user is NOT authenticated:

- block all routes except:
  - login
  - register

---

### Rule 2: Profile Completion

If profile NOT completed:

- block all routes except:
  - profile creation

---

### Rule 3: Valid Session

If session becomes invalid:

- redirect to login
- clear navigation stack

---

## Navigation Stack Rules

- avoid deep nested stacks
- keep flows simple
- pop back correctly
- do not duplicate routes unnecessarily

---

## Back Navigation Behavior

### Android Back Button

- inside tab → pop current screen
- at root of tab → switch to previous tab OR exit app

---

## Deep Linking (Future)

Not required for v1.

Do not implement deep linking.

---

## Navigation Implementation Rules

- centralize routes in router.dart
- do not hardcode navigation everywhere
- use named routes or structured routing

---

## Error Navigation

### Cases

- unauthorized → go to login
- session expired → go to login
- critical failure → show error screen

---

## UX Expectations

- navigation must be smooth
- no unexpected jumps
- clear user flow
- no dead ends

---

## What to Avoid

- skipping auth checks
- skipping profile enforcement
- multiple navigation sources without control
- deep nesting of routes
- inconsistent back behavior

---

## Summary

Navigation must be:

- predictable
- controlled
- guarded
- simple

The user should always understand:

- where they are
- how they got there
- how to go back