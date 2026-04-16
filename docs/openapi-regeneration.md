# OpenAPI Regeneration

## Overview

This document defines how to generate and maintain the API client from the OpenAPI specification.

The OpenAPI spec is the **single source of truth** for backend communication.

All API clients must be generated — never handwritten.

---

## Generator

Use:

- OpenAPI Generator
- generator type: dart-dio

---

## Installation

### Option 1: Using npm
npm install @openapitools/openapi-generator-cli -g


### Option 2: Using Docker
docker pull openapitools/openapi-generator-cli


---

## Input Specification

- OpenAPI JSON file (provided by backend)
- Example: openapi.json

---

## Output Location

Generated code must be placed in:
lib/generated/api_client/


---

## Generation Command

Example command:
openapi-generator-cli generate
-i openapi.json
-g dart-dio
-o lib/generated/api_client


---

## Rules for Generated Code

- do NOT edit generated files manually
- do NOT move generated files
- do NOT rename generated files
- treat generated code as read-only

---

## Customization

If customization is needed:

- use wrapper classes
- use data sources
- do NOT modify generated code

---

## Integration Rules

Generated API must:

- be used only inside data layer
- be wrapped by data sources
- never be accessed directly from UI or domain

---

## Regeneration Process

When backend API changes:

1. Replace or update OpenAPI file  
2. Run generation command  
3. Review generated changes  
4. Update mappers if needed  
5. Update repositories if needed  
6. Run tests  
7. fix breaking changes  

---

## Version Control

### Rules

- commit generated code (recommended)
- keep OpenAPI file in repo (optional but preferred)

---

## Breaking Changes Handling

If API changes:

- identify impacted endpoints
- update DTO mappings
- update domain models if required
- update use cases if required

---

## Safety Rules

- never trust old generated code after API change
- always regenerate
- never mix manual and generated models

---

## Environment Configuration

Base URL must NOT be hardcoded inside generated code.

Handle base URL via:

- configuration
- environment variables
- wrapper layer

---

## Debugging

If API issues occur:

- verify generated client matches spec
- verify request parameters
- verify headers and tokens
- log request/response in development

---

## What to Avoid

- editing generated files
- copying generated code into manual code
- creating parallel API clients
- skipping regeneration after API change

---

## Summary

API client generation must be:

- automated
- consistent
- isolated
- reproducible

Always rely on OpenAPI as the single source of truth.