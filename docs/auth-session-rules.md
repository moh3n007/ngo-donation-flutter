# Auth & Session Rules

## Overview

This document defines how authentication and session management must work.

The app is fully authenticated with no guest mode. All auth logic must be centralized — no feature should implement its own auth handling.

---

## Authentication model

The backend provides an access token and a refresh token.

- Access token is used for API requests
- Refresh token is used to maintain the session when the access token expires

---

## Core rules

1. User must be logged in to use the app
2. Session must persist across app restarts
3. Tokens must be stored in secure storage only
4. Token refresh must be automatic and transparent
5. User should not be forced to re-login unless the session is truly invalid
6. All auth logic must be centralized in the auth feature and core network layer

---

## Auth flows

### Register

1. User enters full name, email, and password
2. API call to register endpoint
3. Response contains tokens and user data

### Login

1. User enters email and password
2. API call to login endpoint
3. Response contains tokens and user data

### After authentication (login or register)

1. Save tokens securely
2. Update auth state
3. Check donor profile
4. If profile missing → force profile creation flow
5. If profile exists → navigate to main app

---

## Session persistence

### On app start

1. Load tokens from secure storage
2. No tokens → go to login screen
3. Tokens exist → attempt session restore

### Session restore

- Try a lightweight authenticated request or validate token locally
- If access token expired → trigger refresh
- If refresh succeeds → continue session
- If refresh fails → logout and redirect to login

---

## Token storage

Store in secure storage:
- access token
- refresh token
- expiry timestamp (if available)

Rules:
- Never store tokens in plain storage (SharedPreferences)
- Never expose tokens outside the data layer
- Never log tokens
- Always overwrite tokens on refresh

---

## Token refresh

### Trigger conditions

- API returns 401 Unauthorized
- Optionally before expiry (proactive refresh)

### Flow

1. Request fails with 401
2. Interceptor pauses the request
3. Call refresh endpoint
4. Receive new tokens
5. Store new tokens
6. Retry the original request

### Concurrency handling (IMPORTANT)

When multiple requests fail simultaneously:
- Only ONE refresh request must execute
- All other requests must wait for the refresh to complete
- Once refresh completes, retry all pending requests

### Retry strategy

- Retry the original request only AFTER successful refresh
- Maximum retry count: 1
- Do NOT create infinite retry loops

---

## Refresh failure

If the refresh fails:
- Clear all tokens from storage
- Reset auth state
- Redirect user to login screen

---

## Logout

Actions:
- Clear secure storage
- Clear in-memory auth state
- Cancel pending requests if possible
- Redirect to login screen

---

## Auth state

Auth state must include:
- `isAuthenticated`
- `isLoading`
- `user` (optional)
- `error` (optional)
- `isRefreshing` (optional)

---

## Edge cases

| Case | Behavior |
|------|----------|
| App opens with expired token | Attempt refresh immediately; logout if it fails |
| Network failure during refresh | Show error; allow retry or logout |
| User logs out during refresh | Cancel refresh; clear tokens immediately |
| Invalid refresh token | Logout immediately |

---

## Security rules

- Never expose tokens to the UI layer
- Never log sensitive data
- Do not store tokens outside secure storage
- Minimize long-lived in-memory token exposure

---

## What to avoid

- Storing tokens in SharedPreferences
- Manual token injection in individual API calls
- Multiple simultaneous refresh calls
- Retry loops without a limit
- Auth logic scattered across multiple features
- Exposing raw API errors to UI
