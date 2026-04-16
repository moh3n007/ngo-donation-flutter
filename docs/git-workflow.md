# Git Workflow

## Overview

This document defines how Git must be used in this project.

Even though this is a single-developer project, a structured workflow is required to keep history clean, avoid mistakes, support future collaboration, and make debugging easier.

---

## Branch strategy

### Main branch

`main` contains stable, production-ready code.

Rules:
- Must always be in a working state
- Must pass all tests
- No direct messy commits

### Feature branches

Create a branch for each feature or task.

Format: `feature/<feature-name>`

Examples: `feature/auth`, `feature/donation`, `feature/inventory`

### Fix branches

Format: `fix/<short-description>`

Example: `fix/login-error`

---

## Workflow steps

1. Create a new branch from `main`
2. Implement the feature or fix
3. Test locally
4. Commit changes
5. Merge into `main`
6. Delete the feature branch

---

## Commit rules

### Format

```
type: description
```

### Types

- `feat` — new feature
- `fix` — bug fix
- `refactor` — code improvement
- `test` — testing changes
- `chore` — maintenance

### Good examples

- `feat: implement donation creation flow`
- `fix: prevent multiple refresh token calls`
- `refactor: split large widget into smaller components`

### Bad examples

- `update code`
- `fix stuff`
- `changes`

### Guidelines

- Keep commits small and focused
- One logical change per commit

---

## Merge rules

- Merge only after local testing passes
- Ensure no errors or broken builds
- Ensure code follows project standards

---

## Generated code handling

Generated API code must:
- Be committed to the repository
- Never be edited manually

When the API changes:
1. Regenerate the client
2. Commit the updated generated code
3. Update affected logic

---

## .gitignore

Ensure `.gitignore` includes:
- `build/`
- `.dart_tool/`
- `.idea/`
- `.vscode/` (optional)
- Generated files from `build_runner` (e.g. `*.g.dart`, `*.freezed.dart`)

---

## Testing before commit

Before committing:
- Run the app to verify basic functionality
- Run `flutter test` to verify tests pass

---

## Versioning (future)

Use semantic versioning when appropriate: `v1.0.0`, `v1.1.0`, etc.

---

## What to avoid

- Committing broken code to `main`
- Large commits with multiple unrelated changes
- Unclear or generic commit messages
- Editing generated files manually
- Skipping tests before merging
