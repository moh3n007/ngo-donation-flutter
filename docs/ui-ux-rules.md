# UI / UX Rules

## Overview

This document defines UI and UX rules for the donor mobile application.

For navigation structure and route guards, see `docs/navigation-flow.md`. For theme and localization tooling, see `docs/tech-stack.md`.

---

## Design principles

The UI must feel simple, clean, calm, trustworthy, and easy to understand.

Avoid:
- cluttered layouts
- overly complex interactions
- unnecessary animations
- confusing navigation

---

## Design system

Use Flutter Material 3 exclusively. Do not mix different design systems.

---

## Theme

Light and dark themes are both required.

Rules:
- Define themes centrally in `lib/app/theme/`
- Never hardcode colors in widgets — always use theme colors
- Use theme extensions where needed
- Maintain contrast and readability in both themes
- Avoid pure black/white extremes in dark mode

---

## Colors

- Primary color for main actions
- Secondary color for accents
- Error color for errors only
- Do not invent random colors — use theme palette consistently

---

## Typography

- Use Material typography scale
- Avoid custom fonts unless explicitly required
- Maintain clear hierarchy: title, subtitle, body, caption

---

## Spacing

- Use a consistent spacing scale (e.g. 8px grid)
- Avoid arbitrary margins and paddings
- Prefer reusable spacing constants

---

## Layout

- Use responsive layouts
- Avoid fixed sizes when possible
- Use flexible widgets (Expanded, Flexible)
- Support different screen sizes

---

## Forms

### Client-side validation (required)

- **Every form must validate on the client before any request is sent to the backend.** Do not rely on the API as the first line of validation for required fields, formats, or length rules that the app can enforce locally.
- Use Flutter’s **`Form`** with a **`GlobalKey<FormState>`**, **`TextFormField`** (or equivalent), and **`validator`** callbacks — not only `TextField` without validation.
- Call **`_formKey.currentState?.validate()`** (or equivalent) in the submit handler; **only if validation passes** should the use case / repository run.
- Prefer **`AutovalidateMode.onUserInteraction`** (or `onUserInteraction` after first submit) so users get timely feedback without guessing.
- **All user-visible validation messages must be localized** (EN/TR via ARB), not hardcoded English strings.
- Keep shared rules (e.g. minimum password length) in one place (constants + validators) so features stay consistent with auth.

### Inline errors and inputs

- Show clear, **inline** error text under fields when validation fails.
- Use **theme-aligned** borders for normal, focused, and error states (see **Visual consistency** below).
- Use proper input types (email keyboard, numeric keyboard, etc.).
- Avoid unnecessarily long forms; split flows when needed.

---

## Visual consistency and reference UI

New screens and reusable components should **match the established look and behavior** of the current app shell, not introduce a second design language.

**Reference implementation:** the **login** and **register** flows under `lib/features/auth/presentation/`:

- **Material 3** only; colors from **`Theme.of(context).colorScheme`** (no ad-hoc hex in feature widgets except where the design system already does so for a specific role, e.g. semantic snack bar colors).
- **Outlined, filled** text fields with rounded corners, **prefix icons**, and distinct **focused** / **error** borders.
- **Primary actions** as **`FilledButton`** with consistent padding and corner radius.
- **Full-height aware** layouts: scroll views with **minimum height** constraints so content can center on large screens while still scrolling when the keyboard opens.
- **Gradients / hero headers** are optional per screen, but **spacing, typography scale, card elevation, and corner radii** should feel the same family as auth unless a doc explicitly calls for a different pattern.

**Feedback:** use the shared **`showAppSnackBar`** API (`lib/core/widgets/app_snackbar.dart`) with the appropriate **`AppSnackKind`** (error, info, warning, success) instead of raw **`SnackBar`** construction, so messaging stays colorful and consistent.

---

## Buttons

Types:
- Primary — main actions
- Secondary — optional actions
- Text — low priority

Rules:
- One primary action per screen
- Avoid multiple competing primary buttons
- Disable buttons when input is invalid

---

## Lists

Every list must handle:
- loading state
- empty state
- error state
- pagination when the backend supports it

---

## Screen states (IMPORTANT)

Every screen must implement all four states:

- **Loading** — show a loader and block interaction
- **Success** — display data clearly
- **Empty** — show a message and guide the user on what to do next
- **Error** — show a clear error message with a retry option

---

## Images

- Use network images with:
  - loading placeholder
  - error fallback
- Prevent layout breaking on image failure

---

## Feedback

- Show success messages when appropriate
- Show error messages clearly
- Never fail silently
- Prefer typed, styled in-app notifications (**`showAppSnackBar`** with **`AppSnackKind`**) for transient feedback; keep **inline validation** on forms for field-level errors

---

## Notifications UI

- Show an unread indicator (badge or dot)
- Visually distinguish read vs unread items
- Keep the layout simple

---

## Localization

Supported languages: English (EN) and Turkish (TR).

Rules:
- Never hardcode user-facing strings
- All text must be localizable
- Account for text expansion (Turkish text may be longer than English)

---

## Accessibility

- Use readable font sizes
- Maintain sufficient color contrast
- Avoid tiny touch targets
- Support screen readers at a basic level

---

## Animation

- Keep animations subtle and purposeful
- Avoid heavy transitions
- Never block user interaction with animations

---

## Error UX

- Never show raw API errors to users
- Map all errors to user-friendly messages
- Always provide a retry option on error screens

---

## Performance UX

- Avoid UI jank and unnecessary rebuilds
- Use efficient widgets (ListView.builder, const constructors)

---

## What to avoid

- Inconsistent UI patterns across features
- Hardcoded styles instead of theme references
- Missing states (loading/empty/error)
- Too many colors outside the theme palette
- Complex interactions without clear user value
