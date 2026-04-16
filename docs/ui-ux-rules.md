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

- Validate input before submission
- Show clear, inline error messages
- Use proper input types (email keyboard, numeric keyboard, etc.)
- Avoid unnecessarily long forms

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
