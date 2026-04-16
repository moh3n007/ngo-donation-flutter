# Roadmap

This document defines the **step-by-step execution plan** for building the donor mobile application from scratch to production-ready.

Cursor must follow this roadmap strictly and **must not skip phases**.

## How this connects to AGENTS.md

This roadmap is the execution plan. `AGENTS.md` is the master rules file. When you say:

```
@AGENTS.md @docs/roadmap.md Start phase X -> task X.Y
```

The AI will:
1. Read `AGENTS.md` for project boundaries and rules
2. Read this file to find the exact phase and task
3. Consult the **phase-doc mapping** in `AGENTS.md` for which specialized docs apply
4. Generate code following all constraints

---

# Phase 0 — Environment Setup

> **Docs to read:** `git-workflow.md`

## Goal
Prepare development environment and base project.

### Tasks

0.1 Install Flutter SDK  
0.2 Verify Flutter installation (`flutter doctor`)  
0.3 Install Android Studio / required SDKs  
0.4 Create a new Flutter project  
0.5 Run the project on emulator/device  
0.6 Initialize Git repository  
0.7 Set up `.gitignore` for Flutter  
0.8 Create initial folder structure (`lib/`, `docs/`, etc.)  
0.9 Add basic README

---

# Phase 1 — Project Foundation

> **Docs to read:** `architecture.md`, `tech-stack.md`, `folder-structure.md`, `coding-standards.md`

## Goal
Set up architecture, dependencies, and core project structure.

### Tasks

1.1 Add dependencies:
- flutter_riverpod
- dio
- freezed
- json_serializable
- build_runner
- flutter_secure_storage
- intl

1.2 Configure code generation tools  
1.3 Set up Clean Architecture base layers:
- core
- features
- shared

1.4 Define base folder structure  
1.5 Set up dependency injection pattern  
1.6 Configure global error handling strategy  
1.7 Configure environment configs (base URL, etc.)

---

# Phase 2 — OpenAPI Integration

> **Docs to read:** `openapi-regeneration.md`, `api-integration.md`, `folder-structure.md`

## Goal
Integrate backend API using generated client.

### Tasks

2.1 Install OpenAPI Generator  
2.2 Generate Dart client using `dart-dio`  
2.3 Place generated code in dedicated folder  
2.4 Create API wrapper layer (do NOT use generated code directly)  
2.5 Create base API service abstraction  
2.6 Implement error mapping from `ProblemDetails`  
2.7 Implement request/response logging (dev only)

---

# Phase 3 — Core Infrastructure

> **Docs to read:** `api-integration.md`, `auth-session-rules.md`, `architecture.md`, `coding-standards.md`, `enum-mapping.md`

## Goal
Build reusable core components used across the app.

### Tasks

3.1 Secure storage service (tokens)  
3.2 Network interceptor:
- attach access token
- handle refresh token

3.3 Implement refresh token flow  
3.4 Create base repository pattern  
3.5 Create domain entity base classes  
3.6 Create DTO ↔ domain mappers  
3.7 Setup pagination abstraction  
3.8 Setup common result/error wrapper

---

# Phase 4 — Authentication

> **Docs to read:** `auth-session-rules.md`, `features.md`, `navigation-flow.md`, `coding-standards.md`

## Goal
Enable full authentication flow.

### Tasks

4.1 Implement Register use case  
4.2 Implement Login use case  
4.3 Implement Token refresh use case  
4.4 Persist tokens securely  
4.5 Session restore on app start  
4.6 Logout flow  
4.7 Auth state management (Riverpod)

---

# Phase 5 — Donor Profile

> **Docs to read:** `features.md`, `product-context.md`, `navigation-flow.md`, `domain-decisions.md`

## Goal
Force donor profile creation after auth.

### Tasks

5.1 Implement Create Donor Profile  
5.2 Implement Get My Profile  
5.3 Implement Update Profile  
5.4 Add validation rules  
5.5 Enforce profile completion before entering main app

---

# Phase 6 — App Shell & Navigation

> **Docs to read:** `navigation-flow.md`, `features.md`, `ui-ux-rules.md`

## Goal
Create main app structure.

### Tasks

6.1 Setup routing system  
6.2 Implement splash screen (session check)  
6.3 Implement auth flow navigation  
6.4 Implement bottom navigation layout:
- Home
- Aid Requests
- Inventory
- Donations
- Profile

6.5 Setup guarded routes (auth required)

---

# Phase 7 — UI System

> **Docs to read:** `ui-ux-rules.md`, `tech-stack.md`, `coding-standards.md`

## Goal
Create scalable UI foundation.

### Tasks

7.1 Setup Material 3 theme  
7.2 Implement light & dark themes  
7.3 Setup localization (EN/TR)  
7.4 Create reusable components:
- buttons
- inputs
- cards
- loading indicators
- error states
- empty states

**Documentation note:** All forms must use **client-side validation before any backend call**, localized error copy, and the patterns described in `docs/ui-ux-rules.md` (Forms). New screens should stay visually aligned with the **login / register** reference UI (theme colors, field decoration, snack bar feedback) — see `docs/ui-ux-rules.md` (Visual consistency).

7.5 Image loading with:
- placeholder
- error fallback
- caching

---

# Phase 8 — Aid Requests Feature

> **Docs to read:** `features.md`, `api-integration.md`, `ui-ux-rules.md`, `enum-mapping.md`, `domain-decisions.md`

## Goal
Show list of aid requests.

### Tasks

8.1 Create domain entities  
8.2 Create repository implementation  
8.3 Create use case (get list)  
8.4 Implement pagination  
8.5 Build UI list screen  
8.6 Add search/filter support  
8.7 Handle loading/empty/error states

---

# Phase 9 — Inventory Feature

> **Docs to read:** `features.md`, `api-integration.md`, `ui-ux-rules.md`, `enum-mapping.md`

## Goal
Enable inventory browsing and search.

### Tasks

9.1 Create domain models  
9.2 Implement repository  
9.3 Implement use cases  
9.4 Build inventory list UI  
9.5 Add search and sorting  
9.6 Implement item detail screen  

---

# Phase 10 — Donation Feature

> **Docs to read:** `features.md`, `api-integration.md`, `domain-decisions.md`, `ui-ux-rules.md`, `enum-mapping.md`

## Goal
Allow users to create and manage donations.

### Tasks

10.1 Create donation domain models  
10.2 Implement create donation use case  
10.3 Support:
- cash donation
- in-kind donation (items)

10.4 Build donation form UI  
10.5 Implement donation list  
10.6 Implement donation details  
10.7 Allow deletion only if status permits (pending)
10.8 Showing summary of all user donations

---

# Phase 11 — Notifications

> **Docs to read:** `features.md`, `api-integration.md`, `ui-ux-rules.md`, `domain-decisions.md`

## Goal
Provide in-app notification system.

### Tasks

11.1 Implement notifications list  
11.2 Implement mark-as-read  
11.3 Setup polling mechanism  
11.4 Display unread indicators  
11.5 Handle pagination  

---

# Phase 12 — Profile & Settings

> **Docs to read:** `features.md`, `ui-ux-rules.md`, `navigation-flow.md`

## Goal
User profile management.

### Tasks

12.1 View profile  
12.2 Edit profile  
12.3 Language switch (EN/TR)  
12.4 Theme switch (light/dark)  
12.5 Logout  

---

# Phase 13 — Testing

> **Docs to read:** `testing-guidelines.md`, `coding-standards.md`

## Goal
Ensure stability.

### Tasks

13.1 Unit tests for:
- use cases
- repositories

13.2 Widget tests for:
- screens
- flows

13.3 Mock API layer  
13.4 Test edge cases and error handling  

---

# Phase 14 — Performance & Cleanup

> **Docs to read:** `coding-standards.md`, `architecture.md`, `testing-guidelines.md`

## Goal
Prepare for production.

### Tasks

14.1 Remove debug logs  
14.2 Optimize rebuilds  
14.3 Optimize API usage  
14.4 Refactor duplicated logic  
14.5 Validate error handling consistency  

---

# Phase 15 — Finalization

> **Docs to read:** `product-context.md`, `testing-guidelines.md`, `git-workflow.md`

## Goal
Release-ready state.

### Tasks

15.1 Update app metadata  
15.2 Final UI polish  
15.3 Verify localization  
15.4 Run full test suite  
15.5 Prepare release build  

---

# Rules for Cursor

- Do NOT skip phases
- Do NOT jump to UI before core is ready
- Always complete one phase before starting the next
- Generate code only for the current phase
- Follow architecture and folder structure strictly
- Always read `AGENTS.md` for project boundaries before starting any phase
- Always read the **"Docs to read"** listed at the top of each phase before generating code
- When unsure about business logic, check `docs/domain-decisions.md`
- When unsure about enum meanings, check `docs/enum-mapping.md`
- When the user says `Start phase X -> task X.Y`, execute exactly that task while respecting all applicable docs