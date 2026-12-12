# Proposal

## Why

The project has not built since 4 July 2026. With the current stable Flutter, `flutter pub get` fails on the `intl` version, so both CI workflows stop at the dependency step and no test or build runs. Three more problems stop the app from compiling once the dependencies are resolved. Because of this, no change to the app can be checked, including the planned teams and coaches work.

## What Changes

- **`intl` version:** the project moves to the version that current Flutter requires.
- **Translation strings:** the 11 files that import the translation strings switch to the place where current Flutter generates them, `lib/l10n/`. The generated files are added to the repository.
- **Two compile errors fixed:** `lib/widgets/main_shell.dart` and `lib/screens/method_detail_screen.dart` declare values as constant that are not constant. The `const` is removed there. The app's behaviour does not change.
- **Leftover file removed:** `test_matrix.dart` is deleted. It is a five-line experiment that nothing uses and that does not compile.
- **Tests repaired where newer Flutter broke them:** tests that fail only because Flutter changed are repaired. A test that uncovers a real defect is reported, not silenced.

## Capabilities

### New Capabilities

(None. This is a repair of the build with no change in behaviour. `skip_specs: true` is set in `.openspec.yaml`.)

### Modified Capabilities

(None)

## Impact

- **Files:**
  - `pubspec.yaml`;
  - 11 Dart files with one changed import line each;
  - 3 generated translation files added under `lib/l10n/`;
  - 2 files with the `const` fix;
  - `test/home_screen_test.dart`, given the translations that the home screen needs;
  - `analysis_options.yaml`, which Flutter updates by itself when the packages are resolved (it excludes the build folder and the platform folders from analysis);
  - `test_matrix.dart`, deleted.
- **Dependency:** the `intl` package moves from version 0.19 to version 0.20. The app uses it in four screens, only to format dates.
- **Out of scope:**
  - the 4 existing analyzer warnings and the roughly 76 info-level notes, mostly deprecations announced by newer Flutter versions. They stop neither a build nor a test.
  - the iOS build workflow. Whether it passes once the dependency step works can only be seen after the change is pushed.
- **Result to verify after the change:** `flutter pub get` succeeds, `flutter analyze` reports no errors, `flutter test` runs, and `flutter build web` succeeds.
