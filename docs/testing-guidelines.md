# Testing Guidelines

## Overview

This document defines the testing strategy for the application.

Testing is required for domain logic, data logic (where meaningful), and critical UI flows.

For testing tools, see `docs/tech-stack.md`.

---

## Testing types

### Unit tests

Focus on: use cases, repositories (with mocks), mappers, utility functions

### Widget tests

Focus on: screens, UI states, user interactions

### Not required in v1

Integration tests, golden tests, end-to-end tests

---

## Test structure

```text
test/
  features/
    auth/
    donation/
  core/
    utils/
```

Mirrors the feature structure under `lib/`.

---

## Naming rules

### Files

Use `*_test.dart` suffix:
- `login_usecase_test.dart`
- `donation_repository_test.dart`
- `donation_screen_test.dart`

### Test cases

Use descriptive names:
- `should return user when login is successful`
- `should throw error when API call fails`

---

## Unit testing rules

### Use cases
- Test both success and failure scenarios
- Mock repositories

### Repositories
- Mock data sources
- Verify mapping logic
- Verify error handling

### Mappers
- Test DTO → entity conversion
- Test entity → DTO conversion (if applicable)

---

## Widget testing rules

### Required states to test

Every screen must be tested for:
- loading state
- success state
- empty state
- error state

### Interaction testing

- Button clicks
- Form input and validation
- Basic navigation triggers

---

## Mocking

- Mock all external dependencies
- Never use real API calls in tests
- Isolate the unit under test

---

## Test data

- Use simple, readable data
- Avoid large complex fixtures
- Reuse test builders when helpful

---

## Error testing

- Test API failure cases
- Test invalid input cases
- Test edge cases and boundary conditions

---

## Coverage priority

1. **Domain layer** — highest priority
2. **Data layer** — medium priority
3. **Presentation layer** — important but selective

---

## Test quality

Good tests must be:
- readable
- isolated
- deterministic
- fast

---

## What to avoid

- Testing implementation details instead of behavior
- Over-mocking everything
- Brittle tests tightly coupled to UI structure
- Skipping error and edge cases
- Writing tests without meaningful assertions

---

## CI consideration (future)

All tests should be runnable via `flutter test`.
