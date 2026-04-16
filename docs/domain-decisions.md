# Domain Decisions

## Overview

This document is used to capture **business rules, assumptions, and decisions** that are NOT explicitly defined in the OpenAPI or backend contract.

It acts as a **source of truth for frontend domain behavior** when backend details are unclear or evolving.

---

## IMPORTANT RULES

- Do NOT invent business logic in code
- If a rule is unclear → check this file
- If still unclear → implement minimal safe behavior and add a TODO
- Always prefer backend truth over frontend assumptions

---

## Current Decisions

### 1. Donation Deletion Rule

- Donations can only be deleted when backend allows it
- Known constraint: only pending donations are deletable

UI behavior:

- show delete option only for eligible donations (if status mapping available)
- still rely on backend validation

---

### 2. Donor Profile Requirement

- User must complete donor profile after authentication
- Main app is blocked until profile exists

---

### 3. Auth Requirement

- Entire app requires authentication
- No guest mode

---

### 4. Notifications

- Notifications are in-app only
- Use polling (no push notifications in v1)

---

### 5. Inventory Usage

- Inventory is read-only
- Used for in-kind donation only

---

### 6. Aid Requests Usage

- Aid requests are read-only
- Used for donor motivation only

---

### 7. Offline Behavior

- No offline-first logic
- No sync queues
- Minimal caching only if necessary

---

### 8. File Upload

- Not supported in v1

---

### 9. Platform Scope

- Android-first
- Must still avoid platform-specific hacks

---

## Pending Decisions

Add new decisions here when needed.

---

## TODO Template

When something is unclear, add:

- Description:
- Current assumption:
- Risk:
- Needs backend confirmation:

---

## Example TODO

Description: meaning of DonationStatus  
Current assumption: 1 = Pending, 2 = Approved, 3 = Rejected  
Risk: UI may show incorrect status  
Needs backend confirmation: Yes  

---

## Maintenance

- update this file when new rules are discovered
- keep it synchronized with backend understanding
- remove TODOs once confirmed

---

## Summary

This file ensures:

- no hidden assumptions
- clear business logic
- consistent behavior across the app