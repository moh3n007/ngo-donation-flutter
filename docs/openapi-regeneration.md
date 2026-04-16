# OpenAPI Regeneration

## Overview

This document defines how to generate and maintain the API client from the OpenAPI specification.

The OpenAPI spec is the **single source of truth** for backend communication. All API clients must be generated — never handwritten.

---

## Generator

- Tool: OpenAPI Generator
- Generator type: `dart-dio`

---

## Installation

### Option 1: npm

```bash
npm install @openapitools/openapi-generator-cli -g
```

### Option 2: Docker

```bash
docker pull openapitools/openapi-generator-cli
```

---

## Input

- OpenAPI JSON file provided by the backend team
- Example filename: `openapi.json`

---

## Output location

```text
lib/generated/api_client/
```

---

## Generation command

```bash
openapi-generator-cli generate \
  -i openapi.json \
  -g dart-dio \
  -o lib/generated/api_client
```

---

## Rules for generated code

- Do NOT edit generated files manually
- Do NOT move or rename generated files
- Treat all generated code as read-only
- If customization is needed, use wrapper classes or data sources — never modify generated code

---

## Integration rules

Generated API must:
- Be used only inside the data layer
- Be wrapped by data sources
- Never be accessed directly from UI or domain

---

## Regeneration process

When the backend API changes:

1. Replace or update the OpenAPI file
2. Run the generation command
3. Review generated changes
4. Update mappers if field shapes changed
5. Update repositories if endpoints changed
6. Run tests to catch breaking changes
7. Fix any breaking changes

---

## Version control

- Commit generated code to the repository (recommended)
- Keep the OpenAPI file in the repo (optional but preferred)

---

## Breaking changes handling

When API changes break existing code:
- Identify impacted endpoints
- Update DTO mappings
- Update domain models if required
- Update use cases if required

---

## Safety rules

- Never trust old generated code after an API change — always regenerate
- Never mix manually written models with generated ones

---

## Environment configuration

Base URL must NOT be hardcoded inside generated code. Handle it via configuration, environment variables, or the wrapper layer.

---

## Debugging API issues

- Verify the generated client matches the current spec
- Verify request parameters and headers
- Verify token attachment
- Log request/response in development mode

---

## What to avoid

- Editing generated files
- Copying generated code into manual files
- Creating parallel API clients alongside the generated one
- Skipping regeneration after an API change
