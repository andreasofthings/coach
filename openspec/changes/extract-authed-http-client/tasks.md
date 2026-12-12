# Tasks

## 1. Service layer

- [x] 1.1 Create `lib/services/api_endpoints.dart` with verbatim endpoint helpers for coach API v1, profile v2, and the Wagtail CMS (`https://www.pramari.de/coach/api/v1`, `https://www.pramari.de/coach/api/v2/profile`, `https://pramari.de/api/v2` — hosts kept exactly as used today, no normalization); verify `flutter analyze` passes
- [x] 1.2 Create `lib/services/api_client.dart`: `AuthedHttpClient` with injected `accessToken()` / `refresh()` callbacks (D1), Bearer header plus `Content-Type: application/json` on bodied requests (D7), exactly-once 401 → refresh → retry skippable via per-request `retryOn401` (D3, D5), `StateError` on missing token (D4), and a `parseEnvelope()` helper handling `results` / `items` / raw-list bodies (D5); verify `flutter analyze` passes
- [x] 1.3 Add `test/services/api_client_test.dart` using `package:http/testing.dart` MockClient, covering: 200 passes the current token through; 401 → refresh → exactly one retry carrying the new token; failed refresh returns the original 401 with no second request; `retryOn401: false` never invokes refresh; missing token throws `StateError`; `parseEnvelope` handles all three body shapes; verify `flutter test test/services/api_client_test.dart` passes

## 2. Migrate WorkshopProvider

- [x] 2.1 Swap workshop HTTP calls to `AuthedHttpClient` and `Api` URLs, delete the `isRetry` / `_addWorkshopInternal` / `_deleteWorkshopInternal` retry twins, and preserve exactly: optimistic add with temp-ID swap, revert on failure, offline delete success without token, temp-ID heuristic fallback, sqflite cache writes, and `updateAuth` semantics; verify `flutter analyze` passes, `flutter test` passes, and grep shows no `isRetry` or direct `http.` calls left in the file

## 3. Migrate ContactProvider

- [x] 3.1 Swap contact HTTP calls, invoke `syncGoogleContacts` with `retryOn401: false` and keep its `connect_url` body parsing on 401 (D3), delete the four retry twins; verify `flutter analyze` and `flutter test` pass and no `isRetry` remains in the file

## 4. Migrate UserProvider

- [x] 4.1 Swap profile fetch and PATCH to the client via the v2 profile endpoint, keep optimistic update/revert and the default-profile fallback on failure, delete the retry twins; verify `flutter analyze` and `flutter test` pass

## 5. Migrate SessionProvider

- [x] 5.1 Swap session fetch/add/delete to the client using the nested `workshops/<id>/sessions` paths, delete the retry twins; verify `flutter analyze` and `flutter test` pass

## 6. Migrate ParticipantProvider

- [x] 6.1 Swap participant fetch/add/delete to the client using the nested `workshops/<id>/participants` paths, delete the retry twins; verify `flutter analyze` and `flutter test` pass

## 7. Integration checks

- [x] 7.1 Verify no leftovers in the five migrated providers (`workshop_provider.dart`, `contact_provider.dart`, `user_provider.dart`, `session_provider.dart`, `participant_provider.dart`): grep them for direct `http.` calls, `Bearer` string building, and any remaining `isRetry` — all must return zero matches. `auth_provider.dart` (its own token calls to the identity provider), `method_provider.dart` and `chat_provider.dart` are out of scope for this change and may keep theirs
- [x] 7.2 Run full `flutter analyze` and `flutter test`; verify both pass with no new warnings

## Workflow follow-up

- Manual smoke on web plus one native target: log in, load workshops/contacts/profile, exercise a token expiry (wait for 401) to confirm transparent refresh (requires staging credentials).
- Project-wide checks are blocked by problems outside this change, seen with Flutter 3.50.1: `flutter pub get` fails because the project declares `intl ^0.19.0`; the generated translation strings land in `lib/l10n/` while the code imports `package:flutter_gen/gen_l10n/app_localizations.dart`, which gives 219 analyzer errors and stops `home_screen_test.dart` and `widget_test.dart` from compiling; `test_matrix.dart` has a compile error. CI runs have failed on every commit since `7b560d5` (2026-07-04), and the latest run stops at the dependency step. The checks for this change were therefore scoped to its own files and to the tests that compile, and they ran with `intl` 0.20.3 through a temporary `pubspec_overrides.yaml` that was removed afterwards. Fixing the project-wide problems is a separate change.
- Archive the change after the project's review requirements are satisfied.
