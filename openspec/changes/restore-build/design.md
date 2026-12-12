# Design

## Context

See proposal.md for why this change exists. The current state that shapes the approach:

- **Toolchain.** Flutter 3.50.1 is the current stable version. It is installed locally, and CI uses the stable channel. Its translations package requires `intl` version 0.20.3 or newer, while `pubspec.yaml` declares `intl ^0.19.0`.
- **Package versions are not fixed.** `pubspec.lock` is ignored by the repository, so every build picks the newest versions that the constraints allow.
- **Translation strings.** The project generates its translation strings from `lib/l10n/app_en.arb` and `app_de.arb` whenever packages are resolved. Flutter 3.50 has removed the virtual package that the app imports the strings from: the installed Flutter's own tool code refuses the setting that would switch it back on. With the project's `l10n.yaml`, the generator now writes three files into `lib/l10n/`.
- **The old import path.** 11 files import `package:flutter_gen/gen_l10n/app_localizations.dart`: `lib/main.dart`, `lib/widgets/main_shell.dart` and nine files in `lib/screens/`. No test file uses that import itself.
- **Analyzer result.** A run on 11 December 2026 with the required `intl` version counted 219 errors. 205 came from the missing translation import. 9 come from `const` on values that are not constant, in `lib/widgets/main_shell.dart` and `lib/screens/method_detail_screen.dart`. 1 is in `test_matrix.dart`. 4 further errors in `lib/services/api_client.dart` were fixed since. The run also showed 4 warnings and about 76 notes at info level.
- **`test_matrix.dart`.** A five-line file at the repository root that calls the chat library without an argument the library now requires.

## Goals / Non-Goals

**Goals:**

- `flutter pub get`, `flutter analyze`, `flutter test` and `flutter build web` run again on the current stable Flutter, locally and in the web workflow.
- No change in what the app does.
- A recorded baseline of the analyzer notes that remain, so that later changes can check that they add none.

**Non-Goals:**

- Fixing the existing warnings and info-level notes.
- Fixing package versions.
- The iOS build workflow.
- Replacing deprecated Flutter imports, such as `package:flutter/material.dart`, with their announced successors.

## Decisions

**D1 — Move `intl` to the version current Flutter requires.**
`pubspec.yaml` declares `intl ^0.20.3`. Alternative considered: keep version 0.19 and pin an older Flutter in CI. Rejected, because it would hold the project on an old toolchain and would not help a developer's own machine.

**D2 — Import the translation strings from where they are generated now, and keep the generated files in the repository.**
Each of the 11 files imports `app_localizations.dart` by a path relative to itself: `l10n/app_localizations.dart` from `lib/main.dart`, and `../l10n/app_localizations.dart` from the screens and the widget. The three generated files are added to the repository.
Alternative considered: switch the old import path back on through `l10n.yaml`. Not possible, because the installed Flutter refuses that setting.
Alternative considered: let every build generate the files and leave them out of the repository. Rejected, because a fresh checkout would not compile before its packages are resolved, and the files would appear as untracked in every checkout.

**D3 — Remove `const` where the value is not constant.**
In `lib/widgets/main_shell.dart`, the four navigation destinations are placed in a constant list, although each label is read from the translations at run time. In `lib/screens/method_detail_screen.dart`, a tip box is declared constant for the same reason. The `const` is removed from the list and from the widgets whose labels come from the translations. Constants inside them, such as icons and text styles, stay as they are. The app behaves as before, because these widgets were never constant.

**D4 — Delete `test_matrix.dart`.**
Nothing in the app or in the tests uses the file. The product owner chose to delete it over repairing it.

**D5 — What a passing check means after this change.**
The analyzer reports a failure as long as any note remains, including notes at info level. Because the existing warnings and notes stay, this change is complete when the analyzer reports no errors. The number of warnings and notes at that point is recorded as the baseline. A later change passes the analyzer check when it adds no warning to the files it changes.

## Risks / Trade-offs

- [Package versions are not fixed] → Every build takes the newest versions that the constraints allow, so a later release of Flutter or of a package can break the build again. Fixing versions is a decision for a later change.
- [A dependency update may change behaviour] → Without a lock file, this update also moves every package to its newest allowed version. The tests and starting the app are the check.
- [Tests may fail for reasons other than the build] → A test that fails only because Flutter changed is repaired. A test that shows a real defect is reported and left failing until the defect is decided on.
- [Generated translation files can fall behind the translation files] → The generator rewrites them whenever packages are resolved, so a changed translation appears as a change in a generated file that is committed together with it.
- [The iOS workflow may fail for another reason once the dependency step passes] → It is checked after the push and is not part of this change.

## Migration Plan

1. Apply the change in one commit. No server and no data are involved.
2. Rollback: revert that commit. The project then needs the older Flutter it last built with in June 2026.
