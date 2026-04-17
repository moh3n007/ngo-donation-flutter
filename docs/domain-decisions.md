# Domain Decisions

## Overview

This document captures **business rules, assumptions, and decisions** that are NOT explicitly defined in the OpenAPI or backend contract.

It acts as a source of truth for frontend domain behavior when backend details are unclear or evolving.

For project-level boundaries (donor-only scope, no offline, no uploads, etc.), see `AGENTS.md`. This file only tracks decisions that required interpretation or assumption.

---

## Rules

- Do NOT invent business logic in code
- If a rule is unclear, check this file first
- If still unclear, implement minimal safe behavior and add a TODO below
- Always prefer backend truth over frontend assumptions

---

## Current decisions

### 1. Donor profile “complete” for routing

The backend exposes donor profiles without a separate “completion” flag in the OpenAPI contract the app uses.

**App rule:** a donor profile is **complete** for navigation when the phone matches the client rule: **exactly 11 digits** (normalized), **starting with `0`**, per `docs/enum-mapping.md`-aligned UX using the Turkish-style mask `0(xxx)xxx-xx-xx`. The app sends **digits only** (no mask characters) to the API. If `GET /api/Donor/me` returns a profile that fails this check, the user is routed to the edit-profile gate (`AppSessionPhase.profileIncomplete`) until a valid phone is saved (via update).

This aligns create-profile validation with post-login checks.

---

### 2. Donation deletion rule

Donations can only be deleted when the backend allows it.

Known constraint: only pending donations are deletable.

UI behavior:
- Show the delete option only for eligible donations (when status mapping is available)
- Always rely on backend validation as final authority

---

## Pending decisions

Add new decisions here as they arise during development.

---

## TODO template

When a business rule is unclear, add an entry here using this format:

- **Description:**
- **Current assumption:**
- **Risk:**
- **Needs backend confirmation:** Yes / No

---

## Example TODO

- **Description:** Meaning of DonationStatus enum values
- **Current assumption:** 1 = Pending, 2 = Approved, 3 = Rejected
- **Risk:** UI may display incorrect status labels
- **Needs backend confirmation:** Yes

---

## Maintenance

- Update this file when new rules are discovered during development
- Keep it synchronized with evolving backend understanding
- Remove TODOs once confirmed with the backend team
