# Auth & Session Rules

## Overview

This document defines how authentication and session management must work in the app.

The app is fully authenticated.

There is no guest mode.

---

## Authentication Model

The backend provides:

- access token
- refresh token

The app must:

- use access token for API requests
- use refresh token to maintain session

---

## Core Rules

1. User must be logged in to use the app  
2. Session must persist across app restarts  
3. Tokens must be stored securely  
4. Token refresh must be automatic  
5. User should not be forced to login again unless session is invalid  
6. All auth logic must be centralized  
7. No feature should implement its own auth logic  

---

## Auth Flow

### Register

1. User enters:
   - full name
   - email
   - password

2. API call:
   - register endpoint

3. Expected result:
   - authentication response (tokens + user)

---

### Login

1. User enters:
   - email
   - password

2. API call:
   - login endpoint

3. Expected result:
   - authentication response (tokens + user)

---

### After Authentication

Immediately after login/register:

1. Save tokens securely  
2. Update auth state  
3. Check donor profile  
4. If profile is missing → force profile creation flow  
5. If profile exists → go to main app  

---

## Session Persistence

### On App Start

1. Load tokens from secure storage  
2. If no tokens:
   - go to login screen  

3. If tokens exist:
   - attempt session restore  

---

### Session Restore

- try a lightweight authenticated request OR rely on token validity
- if access token expired → trigger refresh
- if refresh succeeds → continue session
- if refresh fails → logout

---

## Token Storage

Use secure storage.

### Store:

- access token
- refresh token
- expiry timestamp (if available)

### Rules

- never store tokens in plain storage
- never expose tokens outside data layer
- never log tokens
- always overwrite tokens on refresh

---

## Token Refresh

### When to refresh

- when API returns 401 Unauthorized
- optionally before expiry (proactive refresh)

---

### Flow

1. request fails with 401  
2. interceptor pauses request  
3. call refresh endpoint  
4. receive new tokens  
5. store tokens  
6. retry original request  

---

### Concurrency Handling (IMPORTANT)

Multiple requests may fail at the same time.

Rules:

- only ONE refresh request must be executed
- other requests must wait for refresh to complete
- once refresh completes:
  - retry all pending requests

---

## Refresh Failure

If refresh fails:

- clear all tokens
- reset auth state
- redirect user to login screen

---

## Logout

### Actions

- clear secure storage
- clear in-memory auth state
- cancel pending requests (if possible)
- redirect to login screen

---

## Auth State Management

Auth state must include:

- isAuthenticated
- isLoading
- user (optional)
- error (optional)

Optional:

- isRefreshing

---

## Navigation Rules

### Unauthenticated

User can only access:

- login
- register

---

### Authenticated

User can access:

- donor profile flow
- main app

---

### Profile Enforcement

After authentication:

- call GetDonorProfile
- if profile not found or incomplete:
  - redirect to profile creation screen
- block main navigation until completed

---

## Interceptor Rules

Must implement:

### Auth Interceptor

- attach access token to every request

---

### Refresh Interceptor

- detect 401 responses
- trigger refresh logic
- retry original request

---

### Logging Interceptor

- log requests/responses in development only

---

## Retry Strategy

- retry original request only AFTER successful refresh
- do NOT retry infinitely
- maximum retry: 1

---

## Edge Cases

### Case 1: App opens with expired token

- attempt refresh immediately
- if success → continue
- if fail → logout

---

### Case 2: Network failure during refresh

- show error
- allow retry OR logout depending on UX decision

---

### Case 3: User logs out during refresh

- cancel refresh process
- clear tokens immediately

---

### Case 4: Invalid refresh token

- logout immediately

---

## Security Rules

- never expose tokens to UI
- never log sensitive data
- do not store tokens outside secure storage
- avoid long-lived in-memory exposure

---

## UX Expectations

- seamless login experience
- no unnecessary interruptions
- automatic session recovery
- clear error messages on failure

---

## What to Avoid

- storing tokens in SharedPreferences
- manual token injection in API calls
- multiple refresh calls running simultaneously
- retry loops without limit
- auth logic scattered across features
- exposing raw API errors to UI

---

## Summary

Authentication must be:

- centralized
- secure
- automatic
- resilient

Session management must ensure:

- persistence
- correctness
- minimal friction
- safe recovery from failures