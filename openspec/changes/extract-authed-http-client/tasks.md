# Tasks

## 1. Service layer

- [ ] 1.1 Create `lib/services/api_endpoints.dart` with verbatim endpoint helpers for coach API v1, profile v2, and the Wagtail CMS (`https://www.pramari.de/coach/api/v1`, `https://www.pramari.de/coach/api/v2/profile`, `https://pramari.de/api/v2` — hosts kept exactly as used today, no normalization); verify `flutter analyze` passes
- [ ] 1.2 Create `lib/services/api_client.dart`: `AuthedHttpClient` with injected `accessToken()` / `refresh()` callbacks (D1), Bearer header plus `Content-Type: application/json` on bodied requests (D7), exactly-once 401 → refresh → retry skippable via per-request `retryOn401` (D3, D5), `StateError` on missing token (D4), and a `parseEnvelope()` helper handling `results` / `items` / raw-list bodies (D5); verify `flutter analyze` passes
- [ ] 1.3 Add `test/services/api_client_test.dart` using `package:http/testing.dart` MockClient, covering: 200 passes the current token through; 401 → refresh → exactly one retry carrying the new token; failed refresh returns the original 401 with no second request; `retryOn401: false` never invokes refresh; missing token throws `StateError`; `parseEnvelope` handles all three body shapes; verify `flutter test test/services/api_client_test.dart` passes

## 2. Migrate WorkshopProvider

- [ ] 2.1 Swap workshop HTTP calls to `AuthedHttpClient` and `Api` URLs, delete the `isRetry` / `_addWorkshopInternal` / `_deleteWorkshopInternal` retry twins, and preserve exactly: optimistic add with temp-ID swap, revert on failure, offline delete success without token, temp-ID heuristic fallback, sqflite cache writes, and `updateAuth` semantics; verify `flutter analyze` passes, `flutter test` passes, and grep shows no `isRetry` or direct `http.` calls left in the file

## 3. Migrate ContactProvider

- [ ] 3.1 Swap contact HTTP calls, invoke `syncGoogleContacts` with `retryOn401: false` and keep its `connect_url` body parsing on 401 (D3), delete the four retry twins; verify `flutter analyze` and `flutter test` pass and no `isRetry` remains in the file

## 4. Migrate UserProvider

- [ ] 4.1 Swap profile fetch and PATCH to the client via the v2 profile endpoint, keep optimistic update/revert and the default-profile fallback on failure, delete the retry twins; verify `flutter analyze` and `flutter test` pass

## 5. Migrate SessionProvider

- [ ] 5.1 Swap session fetch/add/delete to the client using the nested `workshops/<id>/sessions` paths, delete the retry twins; verify `flutter analyze` and `flutter test` pass

## 6. Migrate ParticipantProvider

- [ ] 6.1 Swap participant fetch/add/delete to the client using the nested `workshops/<id>/participants` paths, delete the retry twins; verify `flutter analyze` and `flutter test` pass

## 7. Integration checks

- [ ] 7.1 Verify no leftovers: grep `lib/providers/` for direct `http.` calls and `Bearer` string building outside `api_client.dart` (allowed only in `method_provider.dart`, `chat_provider.dart`) and for any remaining `isRetry` — all must return zero matches
- [ ] 7.2 Run full `flutter analyze` and `flutter test`; verify both pass with no new warnings

## Workflow follow-up

- Manual smoke on web plus one native target: log in, load workshops/contacts/profile, exercise a token expiry (wait for 401) to confirm transparent refresh (requires staging credentials).
- Archive the change after the project's review requirements are satisfied.
