# Tasks

**Before starting.** These are not tracked tasks, and both of them block every check below:

- **The project must build with current Flutter.** Today `flutter pub get` fails on the `intl` version, and the translation strings and `test_matrix.dart` produce errors. Fixing that is a separate change.
- **The server contract.** The app is built against the contract in design D2. Trying it against the real server needs the server repository to implement it (see task 2.1 and the follow-up at the end).

## 1. Models

- [ ] 1.1 Add `lib/models/team.dart` with a team (id, name, members, number of workshops it is attached to) and a team member (id, first name, last name, email) that read and write the shapes in design D2 and still load when a field is missing; verify `flutter test test/team_model_test.dart` passes, covering reading, writing and missing fields
- [ ] 1.2 Add `lib/models/coach.dart` with a coach (id, name, email) that reads and writes the shape in design D2; verify `flutter test test/coach_model_test.dart` passes
- [ ] 1.3 Extend the workshop in `lib/models/workshop.dart` with its team (id and name, or none), its primary coach, its supporting coaches, and whether the signed-in coach is the primary coach; a workshop without the new fields must still load, and a workshop planned with a team must send `team` or `team_name`; verify `flutter test test/workshop_test.dart` passes, extended with these cases

## 2. Data loading

- [ ] 2.1 Hand the server contract in design D2 to the server repository, agree the request and response shapes, and record any difference in design.md; verify design.md shows the agreed shapes
- [ ] 2.2 Add `lib/providers/team_provider.dart` that loads the teams the coach reaches, loads one workshop's team with its members, adds a member, removes a member, renames a team and deletes a team, and takes the HTTP client as an optional constructor argument (design D4); verify `flutter test test/providers/team_provider_test.dart` passes, using a mock client to check the paths, the request bodies, the parsed results and the error shown when the server refuses a member
- [ ] 2.3 Add `lib/providers/coach_provider.dart` that loads the list of coaches, adds a supporting coach, removes a supporting coach, hands over the primary role and lets the signed-in coach leave a workshop, with the same optional client; verify `flutter test test/providers/coach_provider_test.dart` passes with a mock client
- [ ] 2.4 Extend `lib/providers/workshop_provider.dart` so that planning a workshop sends `team` (id) or `team_name` (name) as chosen and the temporary workshop is replaced by the server's response, and let this loader take the HTTP client as an optional constructor argument too; verify `flutter test test/providers/workshop_provider_test.dart` passes with a mock client, covering planning without a team, with an existing team and with a new team
- [ ] 2.5 Empty the local workshop cache when the signed-in coach signs out (design D7); verify on a native build that after signing out and signing in as another coach, no workshop of the first coach is listed before the list has loaded
- [ ] 2.6 Provide the new loaders in `lib/main.dart` in the same way as the existing ones; verify `flutter analyze` shows no new issue and the app starts

## 3. Planning a workshop with a team

- [ ] 3.1 Add the team choice to the planning dialog in `lib/screens/workshop_screen.dart`: no team, an existing team from the loader, or a new team by name, and pass the choice to the workshop loader; verify `flutter test test/workshop_screen_test.dart` passes, planning a workshop with each of the three choices and checking what the loader receives
- [ ] 3.2 Add the new English and German strings for the team choice to `lib/l10n/app_en.arb` and `lib/l10n/app_de.arb`; verify `flutter analyze` shows no missing string and both files have the same keys

## 4. Team inside a workshop

- [ ] 4.1 Show the team section in `lib/screens/workshop_detail_screen.dart` with the team's name and its members (name and email address) for a workshop with a team, and nothing for a workshop without a team; verify `flutter test test/workshop_detail_screen_test.dart` passes for a workshop with a team and one without
- [ ] 4.2 Add the dialog that adds a member to the team, by picking one of the coach's contacts or by entering a name and an email address; refuse a missing email address and an email address that already belongs to a member, ignoring letter case; add the English and German strings; verify `flutter test test/workshop_detail_screen_test.dart` passes for a member from contacts, a typed member, a missing email address and an email address already in the team
- [ ] 4.3 Add the action that removes a member from the team; verify `flutter test test/workshop_detail_screen_test.dart` passes for a removed member
- [ ] 4.4 Add the action that renames the team from the team section, refusing an empty name; add the English and German strings; verify `flutter test test/workshop_detail_screen_test.dart` passes for a renamed team and for an empty name
- [ ] 4.5 Add the action that deletes the team from the team section, with a confirmation that states the number of workshops the team is attached to; after the deletion the workshop shows no team and keeps its participants; add the English and German strings; verify `flutter test test/workshop_detail_screen_test.dart` passes for a confirmed deletion and for a cancelled one

## 5. Coaches on a workshop

- [ ] 5.1 Show the coaches section in the workshop details with the primary coach, marked as primary, and the supporting coaches by name; verify `flutter test test/workshop_detail_screen_test.dart` passes
- [ ] 5.2 Add adding and removing supporting coaches, picked from the list of coaches, and handing over the primary role to a supporting coach, in the workshop details; offer these actions only when the signed-in coach is the primary coach; add the English and German strings; verify `flutter test test/workshop_detail_screen_test.dart` passes for a primary coach and for a supporting coach, who is offered none of these actions
- [ ] 5.3 Add leaving a workshop to the coaches section in the workshop details, offered only when the signed-in coach is a supporting coach; after leaving, the workshop disappears from that coach's list; add the English and German strings; verify `flutter test test/workshop_detail_screen_test.dart` passes for a supporting coach who leaves and for a primary coach, who is not offered leaving
- [ ] 5.4 In the workshop list in `lib/screens/workshop_screen.dart`, mark the workshops in which the coach is only a supporting coach, and allow deleting a workshop by swiping only when the coach is the primary coach; add the English and German strings; verify `flutter test test/workshop_screen_test.dart` passes for both cases
- [ ] 5.5 Describe the team inside a workshop (including renaming and deleting the team), the coaches on a workshop, and a supporting coach leaving in the workshop section of `REQUIREMENTS.md`; verify the descriptions agree with the two specs

## 6. Integration checks

- [ ] 6.1 Run `flutter analyze` and `flutter test` for the whole project and confirm that both pass with no new warning; this needs the build fix described at the top

## Workflow follow-up

- Try the complete flow against the real server once it offers the contract in design D2: plan a workshop with a team and check that its members are copied as participants; add a second coach and check that this coach sees the workshop; check that a coach who is not assigned does not see it; change the team and check that the existing workshop is unchanged; rename and delete the team and check that the workshops stay; let a supporting coach leave and check that this coach no longer sees the workshop.
- Archive the change after the project's review requirements are satisfied.
