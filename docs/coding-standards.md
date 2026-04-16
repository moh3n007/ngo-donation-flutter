# Coding Standards

## Overview

This document defines Dart and Flutter coding standards for the project.

For naming conventions, see `docs/folder-structure.md`. For layer responsibilities and dependency rules, see `docs/architecture.md`.

---

## General principles

- Write clean and simple code
- Prefer readability over cleverness
- Follow the single responsibility principle
- Keep files small and focused — one main class per file

---

## Widgets

- Keep widgets small and composable
- Split large widgets into smaller ones
- Avoid deeply nested widget trees
- Use `const` constructors when possible

---

## Forms (Flutter)

- **Validate every form on the device before calling the backend** — see `docs/ui-ux-rules.md` (Forms) for the required pattern (`Form`, validators, localized messages).
- Reuse the same **theme-driven** decoration and layout conventions as the **auth** login/register screens unless a feature doc specifies otherwise.
- Do not submit raw `TextField` values without going through `FormState.validate()` (or an equivalent explicit validation step).

---

## State management

- Use Riverpod exclusively
- Never store business logic inside widgets
- Keep state minimal and clear

---

## Use cases

- One use case per file, single responsibility
- No UI logic inside use cases
- No API logic inside use cases
- Must return domain models only

---

## Error handling

- Handle errors at the repository level
- Convert API errors into domain failures
- UI must show user-friendly messages, never raw API errors

---

## Async code

- Always use `async`/`await`
- Avoid unhandled futures
- Handle loading states properly in providers

---

## Null safety

- Avoid nullable types when possible
- Validate inputs early
- Use the `required` keyword for mandatory parameters

---

## Code duplication

- Extract reusable components into `core/`
- Avoid duplicating mapping or transformation logic
- Prefer shared utilities over copy-pasted code

---

## Comments

- Write comments only to explain WHY, not WHAT
- Avoid obvious or redundant comments

---

## Formatting

- Use standard Dart formatting (`dart format`)
- Keep consistent indentation
- Avoid excessively long lines

---

## Logging

- Log only useful information
- Never log sensitive data (tokens, passwords)
- Disable heavy logging in production builds

---

## What to avoid

- Large classes with multiple responsibilities
- Business logic in UI
- API calls inside widgets
- Duplicated code across features
- Unclear or abbreviated naming
- Unused code left in the codebase
- Deep nesting without extraction
