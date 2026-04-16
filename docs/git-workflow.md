# Git Workflow

## Overview

This document defines how Git must be used in this project.

Even though this is a single-developer project, a structured workflow is required to:

- keep history clean
- avoid mistakes
- support future collaboration
- make debugging easier

---

## Branch Strategy

### Main Branch

- main → stable, production-ready code

Rules:

- must always be in a working state
- must pass tests
- no direct messy commits

---

### Feature Branches

Create a branch for each feature or task.

Format:

feature/<feature-name>

Examples:

- feature/auth
- feature/donation
- feature/inventory

---

### Fix Branches

For bug fixes:

fix/<short-description>

Example:

- fix/login-error

---

## Workflow Steps

1. Create a new branch  
2. Implement feature or fix  
3. Test locally  
4. Commit changes  
5. Merge into main  

---

## Commit Rules

### General

- keep commits small and focused
- one logical change per commit

---

### Format

Use clear commit messages:

type: description

Examples:

- feat: add login use case
- fix: handle token refresh failure
- refactor: simplify donation mapper
- test: add unit test for login use case

---

### Types

- feat → new feature
- fix → bug fix
- refactor → code improvement
- test → testing
- chore → maintenance

---

## Commit Examples

Good:

- feat: implement donation creation flow
- fix: prevent multiple refresh token calls
- refactor: split large widget into smaller components

Bad:

- update code
- fix stuff
- changes

---

## Merge Rules

- merge only after testing
- ensure no errors
- ensure code follows standards

---

## Generated Code Handling

Generated API code must:

- be committed to repository
- not be edited manually

When API changes:

1. regenerate client  
2. commit updated generated code  
3. update affected logic  

---

## Ignored Files

Ensure .gitignore includes:

- build/
- .dart_tool/
- .idea/
- .vscode/ (optional)
- generated files from build_runner

---

## Testing Before Commit

Before committing:

- run app
- run tests:
  flutter test

---

## Branch Cleanup

After merging:

- delete feature branch
- keep repository clean

---

## Versioning (Optional)

For future:

- use semantic versioning (v1.0.0, v1.1.0, etc.)

---

## What to Avoid

- committing broken code
- large commits with multiple changes
- unclear commit messages
- editing generated files manually
- skipping tests

---

## Summary

Git workflow must be:

- simple
- clean
- disciplined

Every change must be:

- traceable
- understandable
- reversible