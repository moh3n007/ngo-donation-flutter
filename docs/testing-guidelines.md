# Testing Guidelines

## Overview

This document defines testing rules and strategy for the application.

The goal is to ensure:

- reliability
- correctness
- maintainability
- confidence in changes

Testing is required for:

- domain logic
- data logic (where meaningful)
- critical UI flows

---

## Testing Types

### 1. Unit Tests

Focus on:

- use cases
- repositories (with mocks)
- mappers
- utility functions

---

### 2. Widget Tests

Focus on:

- screens
- UI states
- user interactions

---

## Not Required (v1)

- integration tests
- golden tests
- end-to-end tests

---

## Tools

- flutter_test
- mocktail or mockito (choose one)

---

## Test Structure
test/
features/
feature_name/
core/

Example:
test/
features/
auth/
donation/
core/
utils/


---

## Naming Rules

### Files

- *_test.dart

Examples:

- login_usecase_test.dart
- donation_repository_test.dart
- donation_screen_test.dart

---

### Test Cases

- use descriptive names

Example:

- should_return_user_when_login_successful
- should_throw_error_when_api_fails

---

## Unit Testing Rules

### Use Cases

- test success scenarios
- test failure scenarios
- mock repositories

---

### Repositories

- mock data sources
- verify mapping logic
- verify error handling

---

### Mappers

- test DTO → entity
- test entity → DTO (if needed)

---

## Widget Testing Rules

### Must Test

- loading state
- success state
- empty state
- error state

---

### Interaction Testing

- button clicks
- form input
- navigation triggers (basic)

---

## Mocking

### Rules

- mock external dependencies
- do not use real API in tests
- isolate unit under test

---

## Test Data

### Rules

- use simple, readable data
- avoid large complex fixtures
- reuse test builders if needed

---

## Error Testing

### Rules

- test API failure cases
- test invalid input cases
- test edge cases

---

## Coverage Goals

### Priority

1. Domain layer → highest priority
2. Data layer → medium
3. Presentation layer → important but selective

---

## What to Avoid

- testing implementation details
- over-mocking everything
- brittle tests tied to UI structure
- skipping error cases
- writing tests without assertions

---

## Test Quality Rules

Good tests must be:

- readable
- isolated
- deterministic
- fast

---

## CI Consideration (Future)

- tests should be runnable via:
  flutter test

---

## Summary

Testing must ensure:

- business logic works correctly
- UI behaves correctly
- errors are handled properly

Tests should give confidence without slowing development.