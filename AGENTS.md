# AGENTS.md

## How to use this documentation system

This project uses a two-file command pattern. To start any work, reference:

```
@AGENTS.md @docs/roadmap.md Start phase X -> task X.Y
```

### What happens

1. **AGENTS.md** gives the AI all project rules, boundaries, and priorities.
2. **docs/roadmap.md** gives the AI the execution plan with phases and tasks.
3. The AI reads the **phase-doc mapping** below to know which specialized docs to consult for that phase.
4. The AI generates code that respects all rules automatically.

### Examples

- `@AGENTS.md @docs/roadmap.md Start phase 0 -> task 0.1`
- `@AGENTS.md @docs/roadmap.md Start phase 4 -> task 4.1`
- `@AGENTS.md @docs/roadmap.md Continue phase 7`
- `@AGENTS.md @docs/roadmap.md What is the status of phase 3?`

### Rules for AI

- Always read AGENTS.md first for project boundaries
- Then read docs/roadmap.md to find the requested phase/task
- Then consult the relevant docs listed in the phase-doc mapping below
- Never skip a phase unless the user explicitly says so
- Never generate code for a phase that has not been reached yet

---

## Phase-doc mapping

This table tells the AI which docs to consult for each roadmap phase.

| Phase | Primary docs to read | Secondary docs |
|-------|---------------------|----------------|
| 0 — Environment Setup | `git-workflow.md` | — |
| 1 — Project Foundation | `architecture.md`, `tech-stack.md`, `folder-structure.md` | `coding-standards.md` |
| 2 — OpenAPI Integration | `openapi-regeneration.md`, `api-integration.md` | `folder-structure.md` |
| 3 — Core Infrastructure | `api-integration.md`, `auth-session-rules.md`, `architecture.md` | `coding-standards.md`, `enum-mapping.md` |
| 4 — Authentication | `auth-session-rules.md`, `features.md` | `navigation-flow.md`, `coding-standards.md` |
| 5 — Donor Profile | `features.md`, `product-context.md` | `navigation-flow.md`, `domain-decisions.md` |
| 6 — App Shell & Navigation | `navigation-flow.md`, `features.md` | `ui-ux-rules.md` |
| 7 — UI System | `ui-ux-rules.md`, `tech-stack.md` | `coding-standards.md` |
| 8 — Aid Requests | `features.md`, `api-integration.md` | `ui-ux-rules.md`, `enum-mapping.md`, `domain-decisions.md` |
| 9 — Inventory | `features.md`, `api-integration.md` | `ui-ux-rules.md`, `enum-mapping.md` |
| 10 — Donation | `features.md`, `api-integration.md`, `domain-decisions.md` | `ui-ux-rules.md`, `enum-mapping.md` |
| 11 — Notifications | `features.md`, `api-integration.md` | `ui-ux-rules.md`, `domain-decisions.md` |
| 12 — Profile & Settings | `features.md`, `ui-ux-rules.md` | `navigation-flow.md` |
| 13 — Testing | `testing-guidelines.md` | `coding-standards.md` |
| 14 — Performance & Cleanup | `coding-standards.md`, `architecture.md` | `testing-guidelines.md` |
| 15 — Finalization | `product-context.md`, `testing-guidelines.md` | `git-workflow.md` |

All doc paths are relative to `docs/`. The AI must always also respect `AGENTS.md` rules regardless of phase.

---

## Mission

Build and maintain a production-grade Flutter mobile application for **donor-only users** of the NGO Donation system.

This app is **Android-first**, built from scratch, and uses the backend OpenAPI contract as the single source of truth for API integration.

The app allows authenticated donor users to:

- register
- log in
- create their donor profile immediately after authentication
- browse aid requests for motivation and awareness
- search inventory items
- create donations
- view their own donations
- delete a donation only when backend rules allow it
- view in-app notifications
- manage their profile

This app is **not** for staff or admin users. Do not generate staff/admin features, roles, screens, routes, dashboards, APIs, or business logic.

---

## Product boundaries

### In scope

- donor authentication
- donor profile creation and update
- donation creation
- donation history and donation details
- aid request listing
- inventory browsing and searching
- in-app notifications
- theme support: light and dark
- localization: English and Turkish
- persistent authenticated session using refresh token
- polling-based notification refresh
- unit tests
- widget tests

### Out of scope

- staff features
- admin features
- web app
- iOS-first optimization
- offline-first architecture
- push notifications
- file upload
- image upload
- chat
- payment gateway assumptions not defined by backend
- any backend contract invention
- any enum meaning invention when labels are not explicitly documented

---

## Instruction priority

When generating code or making architectural decisions, follow this order of authority:

1. `AGENTS.md`
2. `docs/roadmap.md`
3. `docs/product-context.md`
4. `docs/architecture.md`
5. `docs/tech-stack.md`
6. `docs/folder-structure.md`
7. `docs/features.md`
8. `docs/api-integration.md`
9. `docs/auth-session-rules.md`
10. `docs/ui-ux-rules.md`
11. `docs/navigation-flow.md`
12. `docs/coding-standards.md`
13. `docs/testing-guidelines.md`
14. `docs/openapi-regeneration.md`
15. `docs/git-workflow.md`
16. `docs/enum-mapping.md`
17. `docs/domain-decisions.md`

If two instructions conflict, follow the higher-priority file.

---

## Non-negotiable rules

### 1) Respect the backend contract
- Use the OpenAPI specification as the source of truth.
- Do not invent endpoints.
- Do not invent request/response fields.
- Do not assume enum labels when the OpenAPI only provides numeric values.
- If enum meanings are missing, check `docs/enum-mapping.md`.
- If still missing, keep the implementation enum-safe and mark the mapping as unresolved instead of guessing.

### 2) Donor-only scope
- The mobile app must only support donor users.
- Never generate staff/admin flows, even if similar backend concepts exist elsewhere in the system.

### 3) Force donor profile completion
- After authentication, if the donor profile does not exist or is incomplete according to app rules, route the user into the donor-profile-completion flow before allowing access to the main app shell.

### 4) Clean Architecture only
- Keep strict separation between presentation, domain, and data layers.
- Do not let UI depend directly on generated API models.
- Do not couple domain entities to transport DTOs.

### 5) Scalable code over quick hacks
- Prefer maintainable, testable, strongly typed solutions.
- Avoid hidden global state, tight coupling, and feature leakage.

### 6) Generated code discipline
- Generated API client code must live in a dedicated generated layer/folder.
- Do not hand-edit generated files.
- Wrap generated client usage behind data sources/repositories.

### 7) Session persistence
- Keep users logged in using refresh token flow.
- Store sensitive auth data only in secure storage.
- Handle token refresh centrally.

### 8) UI consistency
- Use Material 3.
- Support light and dark themes.
- Support English and Turkish from the beginning.
- Build a clean, simple, scalable donor-facing UI.

### 9) Testing discipline
- Add unit tests for domain/data logic where valuable.
- Add widget tests for critical presentation flows.
- Do not generate untestable architecture.

### 10) No fake business logic
- If a rule is backend-driven, do not emulate it incorrectly in the client.
- Example: donation deletion should only be available when backend validations allow it. If the backend allows deleting only pending donations, reflect that rule conservatively in the UI and still rely on backend enforcement.

---

## Expected app shape

The app should evolve toward this high-level structure:

- splash/session restore
- auth flow
  - register
  - login
- donor profile completion flow
- main app shell with bottom navigation
  - home
  - aid requests
  - inventory
  - donations
  - profile
- notifications access
- donation creation flow
- donation details flow
- profile edit flow
- settings actions such as language/theme/logout

The exact routes, modules, and feature boundaries must follow the referenced docs.

---

## Required implementation style

- Prefer small, focused, composable files.
- Prefer explicit types.
- Prefer immutable models.
- Prefer feature-first organization under a clean architectural boundary.
- Prefer dependency injection patterns compatible with the chosen stack.
- Keep async state, loading states, empty states, and error states explicit.
- Keep localization-ready strings out of widgets when possible.
- Keep image loading resilient with placeholder and fallback handling.
- Keep pagination handling consistent across list-based features.
- **Forms:** validate all user input **on the client before any API call** (`Form` + validators + localized error copy). See `docs/ui-ux-rules.md`.
- **UI consistency:** new screens and shared widgets should follow the same **Material 3 theme usage and interaction patterns** as the existing **login and register** flows (colors from `ColorScheme`, outlined filled fields, shared snack bar helper). See `docs/ui-ux-rules.md` (Visual consistency).

---

## What to avoid

- giant god files
- feature code mixed across unrelated folders
- UI widgets calling API clients directly
- business logic inside widgets
- submitting forms **without** client-side validation when the backend will reject obvious invalid input
- one-off visual styles that break consistency with the **auth** reference UI (hardcoded colors, mismatched radii/spacing) without a documented exception
- duplicated DTO/domain mapping logic everywhere
- manually maintained models that duplicate generated OpenAPI transport models without purpose
- magical constants scattered across the codebase
- premature offline synchronization logic
- backend assumptions that are not documented
- role expansion beyond donor users

---

## Cursor behavior expectations

When asked to generate code, always:

1. identify the target feature and layer
2. follow the folder structure and architecture docs
3. reuse existing abstractions when appropriate
4. avoid creating parallel patterns for the same problem
5. generate only the files needed for the requested step
6. keep generated code aligned with OpenAPI-based integration
7. add or update tests when the change affects logic or presentation behavior
8. avoid broad refactors unless explicitly requested
9. explain important architectural decisions briefly when generating larger chunks
10. flag missing business information instead of guessing

---

## Documentation map

This file references the following documents:

- `docs/roadmap.md` — execution plan, phases, and tasks
- `docs/product-context.md` — product goals, user journeys, scope
- `docs/architecture.md` — Clean Architecture, layers, dependency direction
- `docs/tech-stack.md` — required frameworks, libraries, tools
- `docs/folder-structure.md` — exact file/folder layout
- `docs/features.md` — feature list, use cases, relationships
- `docs/api-integration.md` — API data flow, DTOs, mappers, error handling
- `docs/auth-session-rules.md` — auth flow, tokens, session persistence
- `docs/ui-ux-rules.md` — design system, states, accessibility
- `docs/navigation-flow.md` — routes, guards, tab structure
- `docs/coding-standards.md` — naming, formatting, layer rules
- `docs/testing-guidelines.md` — test types, structure, mocking
- `docs/openapi-regeneration.md` — client generation, regeneration process
- `docs/git-workflow.md` — branches, commits, merge rules
- `docs/enum-mapping.md` — backend enum value meanings
- `docs/domain-decisions.md` — business rules not in OpenAPI

If any referenced file does not exist yet, do not invent its contents silently. Create only what is requested next.

---

## Current project facts

- Flutter mobile app
- Android-first
- donor-only
- fresh new app
- Clean Architecture
- scalable production-minded structure
- generated API client from OpenAPI
- persistent login with refresh token
- in-app notifications only
- polling-based notification strategy
- no file/image upload
- no offline-first requirement
- EN/TR localization
- dark mode support
- Material 3
- bottom navigation app
- unit tests and widget tests required
- single developer workflow
- one master `AGENTS.md` references focused docs

---

## Rule for missing enum meanings

The backend OpenAPI includes enums whose business labels may not be fully described in the contract.

For any enum-based UI or domain behavior:

- first check `docs/enum-mapping.md`
- if mapping exists, use it consistently
- if mapping does not exist, do not guess labels or business semantics
- generate safe placeholder handling and leave a clear TODO reference to the mapping file

---

## Rule for domain uncertainties

If business behavior is not visible in OpenAPI and not defined in docs:

- check `docs/domain-decisions.md`
- if absent there too, do not fabricate logic
- implement the safest minimal behavior
- leave a clear note for follow-up

---

## Success criteria

A correct implementation should be:

- donor-only
- OpenAPI-aligned
- modular
- testable
- localization-ready
- theme-ready
- scalable
- cleanly layered
- easy to continue feature by feature without architectural rewrites