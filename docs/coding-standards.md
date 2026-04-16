# Coding Standards

## Overview

This document defines coding standards for the project.

The goal is to ensure:

- consistency
- readability
- maintainability
- scalability

All code must follow these rules.

---

## General Principles

- write clean and simple code
- avoid unnecessary complexity
- prefer readability over cleverness
- follow single responsibility principle
- keep files small and focused

---

## Naming Conventions

### Files

- use snake_case

Examples:

- donation_repository_impl.dart
- get_donations_usecase.dart
- donation_screen.dart

---

### Classes

- use PascalCase

Examples:

- DonationRepository
- GetDonationsUseCase
- DonationScreen

---

### Variables

- use camelCase

---

### Constants

- use camelCase or lowerCamelCase
- group constants logically

---

## File Structure Rules

- one main class per file
- avoid multiple unrelated classes in one file
- keep files short and focused

---

## Layer Rules

### Presentation Layer

- no business logic
- no API calls
- use providers to access use cases

---

### Domain Layer

- pure Dart only
- no Flutter imports
- no external dependencies
- contains:
  - entities
  - repositories (interfaces)
  - use cases

---

### Data Layer

- handles API and data mapping
- contains:
  - datasources
  - DTOs
  - mappers
  - repository implementations

---

## Widgets

### Rules

- keep widgets small
- split large widgets into smaller ones
- avoid deeply nested widget trees
- use const constructors when possible

---

## State Management

### Rules

- use Riverpod
- do not store business logic inside widgets
- keep state minimal and clear

---

## Use Cases

### Rules

- one use case = one responsibility
- no UI logic inside use cases
- no API logic inside use cases
- return domain models only

---

## Repositories

### Rules

- defined in domain
- implemented in data layer
- hide implementation details

---

## Error Handling

### Rules

- handle errors at repository level
- convert to domain failures
- UI must show user-friendly messages

---

## Async Code

### Rules

- always use async/await
- avoid unhandled futures
- handle loading states properly

---

## Null Safety

### Rules

- avoid nullable types when possible
- validate inputs
- use required keyword where needed

---

## Code Duplication

### Rules

- avoid duplicate logic
- extract reusable components
- use shared utilities in core/

---

## Comments

### Rules

- write comments only when needed
- explain WHY, not WHAT
- avoid obvious comments

---

## Formatting

### Rules

- use standard Dart formatting
- keep consistent indentation
- avoid long lines

---

## Testing

### Rules

- write testable code
- avoid tightly coupled logic
- separate concerns clearly

---

## Logging

### Rules

- log only useful information
- do not log sensitive data
- disable heavy logs in production

---

## What to Avoid

- large classes with multiple responsibilities
- business logic in UI
- API calls inside widgets
- duplicated code
- unclear naming
- unused code
- deep nesting

---

## Summary

Code must be:

- clean
- consistent
- modular
- easy to understand

Every file and function must have a clear purpose.