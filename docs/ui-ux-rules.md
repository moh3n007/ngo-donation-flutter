# UI / UX Rules

## Overview

This document defines the UI and UX rules for the donor mobile application.

The goal is to ensure:

- consistency
- simplicity
- scalability
- accessibility
- a clean donor-friendly experience

---

## Design Principles

The UI must feel:

- simple
- clean
- calm
- trustworthy
- structured
- easy to understand

Avoid:

- cluttered layouts
- overly complex interactions
- unnecessary animations
- confusing navigation

---

## Design System

### Material 3 (required)

- use Flutter Material 3
- follow Material guidelines
- do not mix different design systems

---

## Theme

### Required

- light theme
- dark theme

### Rules

- define themes centrally
- do not hardcode colors in widgets
- use theme extensions where needed
- maintain contrast and readability

---

## Colors

### Guidelines

- primary color → main actions
- secondary color → accents
- error color → errors only

### Rules

- do not invent random colors
- use theme colors only
- maintain consistent color usage

---

## Typography

### Rules

- use Material typography
- avoid custom fonts unless required
- maintain hierarchy:
  - title
  - subtitle
  - body
  - caption

---

## Spacing

### Rules

- use consistent spacing scale (e.g. 8px grid)
- avoid arbitrary margins/paddings
- prefer reusable spacing constants

---

## Layout

### Rules

- use responsive layouts
- avoid fixed sizes when possible
- use flexible widgets (Expanded, Flexible)
- support different screen sizes

---

## Navigation

### Structure

Bottom navigation is required after authentication.

Main sections:

- Home
- Aid Requests
- Inventory
- Donations
- Profile

---

### Rules

- navigation must be predictable
- avoid deep nested navigation
- use clear back behavior

---

## Forms

### Rules

- validate input
- show clear error messages
- use proper input types (email, number, etc.)
- avoid long forms when possible

---

## Buttons

### Types

- primary → main actions
- secondary → optional actions
- text → low priority

### Rules

- one primary action per screen
- avoid multiple competing primary buttons
- disable button when invalid

---

## Lists

### Rules

- support loading state
- support empty state
- support error state
- support pagination when needed

---

## States (IMPORTANT)

Every screen must support:

### Loading State

- show loader
- block interaction

---

### Success State

- show data clearly

---

### Empty State

- show message
- guide user what to do next

---

### Error State

- show clear error message
- allow retry

---

## Images

### Rules

- use network images
- include:
  - loading placeholder
  - error fallback
- avoid layout breaking on image failure

---

## Feedback

### Rules

- show success messages when needed
- show error messages clearly
- avoid silent failures

---

## Notifications (UI)

### Rules

- show unread indicator
- distinguish read vs unread
- keep layout simple

---

## Localization

### Required languages

- English (EN)
- Turkish (TR)

### Rules

- do not hardcode strings
- all text must be localizable
- support text expansion (TR may be longer)

---

## Accessibility

### Rules

- use readable font sizes
- maintain color contrast
- avoid tiny clickable areas
- support screen readers (basic level)

---

## Dark Mode

### Rules

- ensure readability
- adjust colors properly
- avoid pure black/white extremes

---

## Animation

### Rules

- keep animations subtle
- avoid heavy transitions
- do not block user interaction

---

## Error UX

### Rules

- never show raw API errors
- map errors to user-friendly messages
- provide retry option

---

## Performance UX

### Rules

- avoid UI jank
- avoid unnecessary rebuilds
- use efficient widgets

---

## What to Avoid

- inconsistent UI patterns
- hardcoded styles
- missing states (loading/empty/error)
- too many colors
- deep navigation stacks
- complex interactions without value

---

## Summary

The UI must be:

- consistent
- simple
- responsive
- user-friendly
- scalable

Every screen must:

- follow theme
- handle all states
- be predictable for the user