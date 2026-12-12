# Proposal

## Why

Today a workshop is a single event with a list of participants that is typed in by hand, one person at a time, and it belongs only to the coach who planned it. Coaches who work with the same group of people have to enter that group again for every workshop, and a second coach has no way to see or work on a workshop that someone else planned. This change gives a workshop its team and its coaches, so that planning a workshop for an existing group takes one step and coaches can work together without their workshops becoming public.

## What Changes

- **Teams inside workshops.** While planning a workshop, a coach creates a team (a named group of people) or picks a team they already work with. Team members are added and removed from inside a workshop. There is no separate teams screen.
- **Participants copied from the team.** When a workshop is planned with a team, the team's members become the workshop's participants. Later changes to the team leave workshops that already exist unchanged.
- **Coaches on a workshop.** Every workshop has exactly one primary coach, who is responsible for it and will later send its invitations. A workshop can also have supporting coaches.
- **Private workshops.** Only the coaches assigned to a workshop can see it, together with its team and its participants. A coach's workshop list shows exactly the workshops that coach is assigned to.
- **Coach list.** The primary coach picks supporting coaches from a list of coaches.
- **A supporting coach can leave.** A supporting coach can stop working on a workshop on their own.
- **A team can be renamed and deleted later.** Deleting a team leaves the workshops it was attached to in place, without a team.
- **Existing workshops stay as they are.** They keep their participants and have no team. The coach who planned a workshop is its primary coach.

## Capabilities

### New Capabilities

- `workshop-team`: a team attached to a workshop. Creating or picking a team while planning, managing its members from inside a workshop, copying its members as participants, and renaming or deleting the team.
- `workshop-coaches`: the primary and supporting coaches of a workshop, assigning coaches, a supporting coach leaving, and the privacy of workshops.

### Modified Capabilities

(None. The project has no existing specs.)

## Impact

- **App models:** new team and coach models. The workshop model gains its team and its coaches.
- **App data loading:** new data loaders for teams and for coaches. The workshop loader sends the chosen team when a workshop is planned.
- **App screens:** the workshop list and its planning dialog, and the workshop details (team with its members, renaming and deleting the team, coaches, a supporting coach leaving). New English and German strings.
- **Server (separate repository, not part of this repository):** the server must offer teams, a list of coaches, the new workshop fields, and must enforce that only assigned coaches receive a workshop. It copies the team's members into the participants when a workshop is planned with a team, renames and deletes teams, and lets a supporting coach leave. The design describes what the app needs from the server.
- **Out of scope:**
  - team goals;
  - using a workshop as a template for new workshops, which is planned as a later change;
  - invitations and the calendar;
  - changing or adding the team of a workshop after it is planned, because workshops cannot be edited yet;
  - merging people across the coaches' Google accounts beyond the rule that an email address identifies a person within a team.
- **Known constraint:** the project does not build with current Flutter (the `intl` version, the translation-string imports, `test_matrix.dart`). The checks in the tasks need this fixed first.
