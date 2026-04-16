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

### 1. Donation deletion rule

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
