# Design

## Context

Five providers (`workshop`, `contact`, `user`, `session`, `participant`) call `package:http` directly. Each request site repeats: Bearer header construction, 401 → `_auth.refresh()` → single retry, and (for list endpoints) `results` ?? `items` ?? raw-list envelope parsing — 16 copies that have already drifted. `AuthProvider.refresh()` is already single-flight (`_refreshFuture`), so concurrency is solved upstream and must not be re-solved here.

## Goals / Non-Goals

**Goals:**
- One place that owns: Bearer attachment, the 401 → refresh → retry-once flow, and envelope parsing.
- One place that owns endpoint URLs.
- Make the auth-transport logic unit-testable without `flutter_secure_storage` or network.

**Non-Goals:**
- No behavior change of any kind: status-code handling, optimistic updates/reverts, offline paths, and `updateAuth` fetch semantics stay byte-for-byte equivalent.
- No changes to `MethodProvider` (CMS token, not user auth), `ChatProvider` (Matrix SDK transport; already calls `auth.refresh()` itself), `main.dart`, screens, or models.
- No offline/sync strategy (thread 2), no bug fixes for the sharp edges identified during exploration (thread 3) — this change only makes their future home exist.

## Decisions

**D1 — Callback injection, not `AuthProvider` dependency.**
`AuthedHttpClient` takes `String? Function() accessToken` and `Future<bool> Function() refresh` instead of holding `AuthProvider`. Rationale: `AuthProvider` is concrete and wired to `flutter_secure_storage`/`flutter_appauth`/`app_links`; mocking it in tests means faking platform channels. Callbacks make the client a pure unit. Providers wire them as closures over their existing `_auth` field (captured by reference, so `updateAuth` swaps stay live). Alternative considered: holding `AuthProvider` directly — less wiring, but untestable.

**D2 — Client returns raw `http.Response`; providers keep all status-code and state logic.**
The client is a transport, not a repository. Typed result objects (`ApiResult<T>`) were considered and rejected: they'd force rewriting every provider body, expanding blast radius against the "pure refactor" goal.

**D3 — Per-request `retryOn401` flag, default `true`; only `syncGoogleContacts` passes `false`.**
Reason: a not-Google-connected user gets 401 with a `connect_url` body from the sync endpoint, and today's code returns that *without* attempting a refresh. Blind transport-level refresh would introduce a new failure mode: a transient refresh failure logs the user out for merely tapping "sync". The provider keeps parsing the 401 body for `connect_url`. Because `retryOn401: false` disables the transport retry entirely, the plain-401 (expired token) refresh-and-retry for this endpoint stays provider-side, reproducing both original branches exactly: `connect_url` present → return without refresh; plain 401 → refresh and retry once.

**D4 — Missing-token handling stays with the caller.**
Providers keep their current `token == null` guards (which drive divergent behaviors: silent no-op, `return false`, offline-delete-succeeds). If a caller skips the guard, the client throws `StateError` — a programmer error, not a runtime condition. Alternative: client no-ops on missing token — rejected, it would silently convert forgotten guards into false-success flows like offline delete.

**D5 — Retry semantics: exactly once, only after a successful refresh — identical to today.**
POST requests are retried after refresh, as today (theoretical double-create on server-side races is a pre-existing quirk, documented here, not fixed). Envelope helper handles the `Map{results|items}` / `List` cases; single-object endpoints (profile) keep parsing their own bodies.

**D6 — Endpoint constants are verbatim.**
`https://www.pramari.de/coach/api/v1/...` vs `https://www.pramari.de/coach/api/v2/profile` vs `https://pramari.de/api/v2/pages/...` (CMS, no `www`, no `/cms`) are preserved exactly — no host normalization in a refactor. The `/innovation/` → `/coach/` URL sanitizer stays in `AuthProvider` (auth-only quirk).

**D7 — Client always sets `Content-Type: application/json` on bodied requests.**
Today one `http.delete` omits the header; harmless normalization, called out here so the diff isn't surprising.

## Risks / Trade-offs

- [Subtle per-provider drift gets silently "normalized"] → Each migration step is one provider, reviewed against its old behavior; the design lists every intentional normalization (D3, D7) so anything else in a diff is a bug.
- [Refresh-failure during a background retry logs the user out mid-use] → Pre-existing behavior of `_doRefresh` (failure → `logout()`); unchanged. The single-flight refresh prevents parallel refresh stampedes when multiple providers hit 401 together.
- [`UserProvider.fetchProfile` treats a final 401 as an error] → One deliberate micro-change: today a 401 whose refresh succeeds but whose retry 401s again leaves `_hasError == false` (inconsistent with how the same provider treats every other error status). With transport-level retry the paths merge; the final 401 sets `_hasError = true` and applies the `??=` default-profile fallback. Profile data is unaffected (`_profile ??=` keeps any previously loaded profile); only the error flag in this rare double-failure case changes.
- [Workshop add and delete are undone after a failed retry] → One more deliberate micro-change, found during verification. When a request gets a 401, the refresh succeeds and the retried request still fails, `addWorkshop` now removes the temporary workshop and `deleteWorkshop` now restores the deleted one. The old `isRetry` twins ran a second pass without the first pass's reference to the optimistic change, so the old code left the temporary workshop in the list and left the deleted workshop removed locally. The new behavior is the intended revert on failure; it is listed here so the difference is not mistaken for a bug.
- [Dead client code if migration stalls mid-way] → Migration order ships client + tests first, then one provider per step; every step compiles and analyzes clean, so an interrupted series is still a valid repo state.
- [HTTP-level tests don't cover provider wiring] → Provider wiring is a two-line constructor call; `flutter analyze` plus existing app behavior covers it. Deeper provider tests are out of scope (no injection points exist yet in providers themselves).

## Migration Plan

1. Add `lib/services/api_endpoints.dart` + `lib/services/api_client.dart` (+ envelope helper) with tests. No provider imports it yet — zero-risk landing.
2. Migrate one provider at a time, in this order: `workshop` (largest, proves the optimistic/offline paths) → `contact` (proves `retryOn401: false`) → `user` → `session` → `participant` (proves the trivial case). After each: `flutter analyze` and tests pass; commit per provider so any step can be reverted independently.
3. Rollback: revert the per-provider commit; client files can also be deleted outright once no provider imports them.

## Open Questions

None — the four semantic decisions surfaced during exploration (D3, D4, D5, D6) were resolved against the existing code.
