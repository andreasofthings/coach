# Proposal

## Why

Five providers each hand-roll the same authenticated-HTTP ceremony — Bearer header, 401 → token-refresh → retry-once, response-envelope parsing, optimistic-update plumbing — and the copies have drifted (different `updateAuth` fetch semantics, different retry ergonomics). Every new server-backed feature re-pays this cost and re-risks the mistakes (e.g. a 401 handler that refreshes when it shouldn't logs the user out).

## What Changes

- Add `lib/services/api_client.dart`: an `AuthedHttpClient` that owns Bearer-token attachment and the single-flight 401 → refresh → retry-once flow, with a per-request `retryOn401` opt-out (needed by Google contact sync, whose 401 responses carry a `connect_url` body and must not trigger a refresh). Deps on `AuthProvider` are injected as callbacks (`accessToken()`, `refresh()`), so the client is unit-testable without secure storage or the IdP.
- Add `lib/services/api_endpoints.dart`: central, verbatim endpoint constants (coach API v1, profile v2, Wagtail CMS) replacing the hardcoded URL strings scattered across providers.
- Add an envelope-parsing helper (`results` ?? `items` ?? raw JSON list) replacing the four inline copies.
- Migrate `WorkshopProvider`, `ContactProvider`, `UserProvider`, `SessionProvider`, and `ParticipantProvider` to the client; the `isRetry`/`_xxxInternal` method twins disappear from their public and private surfaces.
- No behavior change: status-code handling, optimistic updates and reverts, offline paths (workshop offline delete, no-token guards), and `updateAuth` semantics are preserved as-is. Out of scope: `MethodProvider` (CMS token, not user auth), `ChatProvider` (Matrix SDK transport), the `updateAuth` fetch-semantics drift, and all offline/sync strategy work.

## Capabilities

### New Capabilities

(none — pure internal refactor; no externally observable behavior changes. `skip_specs: true` is set in `.openspec.yaml`.)

### Modified Capabilities

(none)

## Impact

- **New code:** `lib/services/api_client.dart`, `lib/services/api_endpoints.dart` (new `services/` layer, consistent with existing `models/`/`providers/` organization).
- **Modified:** `lib/providers/workshop_provider.dart`, `contact_provider.dart`, `user_provider.dart`, `session_provider.dart`, `participant_provider.dart` — HTTP calls swapped for client calls; ~250 lines removed net.
- **Untouched:** `main.dart` wiring, all screens/widgets, models, `AuthProvider` (its `refresh()` single-flight remains the only token-rotation path), `MethodProvider`, `ChatProvider`.
- **New tests:** `test/services/api_client_test.dart` covering pass-through, 401→refresh→retry-once, refresh-failure (original 401 returned, no loop), and `retryOn401: false`.
