# Tasks

## 1. Dependencies

- [x] 1.1 Change the `intl` version in `pubspec.yaml` to `^0.20.3` and run `flutter pub get`; verify the command succeeds without an override file

## 2. Translation strings

- [x] 2.1 Change the import of the translation strings in the 11 files to the generated file, as described in design D2; verify `flutter analyze` reports no unresolved import and no undefined name that comes from the translation strings
- [x] 2.2 Add the three generated files in `lib/l10n/` to the repository (`app_localizations.dart`, `app_localizations_de.dart`, `app_localizations_en.dart`); verify the three files exist there, Git does not ignore them, and `flutter analyze` reports no error for them

## 3. Compile errors

- [x] 3.1 Remove the `const` from the navigation destinations in `lib/widgets/main_shell.dart`, as described in design D3; verify `flutter analyze` reports no error in that file
- [x] 3.2 Remove the `const` from the tip box in `lib/screens/method_detail_screen.dart`, as described in design D3; verify `flutter analyze` reports no error in that file
- [x] 3.3 Delete `test_matrix.dart`; verify the file no longer exists and `flutter analyze` no longer reports it

## 4. Checks

- [x] 4.1 Run `flutter analyze` for the whole project and confirm that it reports no errors; write the number of remaining warnings and of notes at info level into the baseline line in the follow-up section below; verify no error is listed
- [x] 4.2 Run `flutter test`; repair a test that fails only because Flutter changed, and write down a test that shows a real defect in the follow-up section below instead of changing that test; verify `flutter test` passes, or the failing test and the defect it shows are written down there
- [x] 4.3 Run `flutter build web`; verify the build succeeds

## Workflow follow-up

- Baseline after the build repair (12 December 2026, Flutter 3.50.1): `flutter analyze` reports no errors, 4 warnings and 67 notes at info level. The warnings are an unused import in `lib/models/participant.dart` and in `lib/models/session.dart`, an unnecessary null check in `lib/providers/auth_provider.dart`, and an unnecessary `!` in `lib/providers/chat_provider.dart`. A later change passes the analyzer check when it adds no warning to the files it changes.
- Start the app after signing in and check that the home screen, the workshop list, a workshop's details and the contacts open and show their texts.
- After the push, check that the "Build and Deploy to GitHub Pages" workflow passes again, and see how the "iOS Build" workflow behaves.
- Decide in a later change whether package versions should be fixed.
- Archive the change after review.
