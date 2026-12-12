# Design

## Context

See proposal.md for why this change exists. The current state that shapes the approach:

- **The workshop is the centre of the app.** `WorkshopScreen` holds the list of workshops and the planning dialog (title, location mode, type, date, duration, participant count). `WorkshopDetailScreen` shows participants and sessions and has a dialog to add each. Workshops can be planned and deleted, but not edited.
- **Workshop data loading.** `WorkshopProvider` loads the list, plans a workshop optimistically with a temporary id, deletes workshops (including an offline delete), and caches the list in a local database on native platforms. Participants, sessions and contacts are loaded without a cache.
- **Contacts.** `ContactProvider` holds one flat list of the coach's contacts, synced from Google or typed in.
- **Server access.** Every data loader talks to the server through `AuthedHttpClient` (`lib/services/api_client.dart`) with URLs from `Api` (`lib/services/api_endpoints.dart`). The loaders are wired in `main.dart` and receive the signed-in coach's access through `AuthProvider`.
- **The server is a separate repository.** Its source is not available here. What is known is its public behaviour: the coach API version 1 under `https://www.pramari.de/coach/api/v1`, and list responses wrapped in a `results` or `items` envelope or given as a bare list.
- **No coaches, teams or identity.** The app knows nothing about other coaches or teams, and has no id for the signed-in coach.

## Goals / Non-Goals

**Goals:**

- Give the app everything the two specs require, against a server contract that this document states.
- Keep the workshop as the only place where teams and coaches are reached.
- Keep the offline behaviour of the workshop list, without letting it show one coach's workshops to another coach.

**Non-Goals:**

- Implementing the server. That work belongs to the server repository.
- Team goals, invitations, the calendar, and editing a workshop (including adding or changing its team after planning).
- Merging into one record people who exist in several coaches' Google accounts.
- Using a workshop as a template for a new workshop. The product owner plans this as a later change.

## Decisions

**D1 — The server enforces privacy and copies the participants; the app shows what the server returns.**
Only the server knows which coach may see which workshop, so it returns each coach only the workshops that coach is assigned to and refuses all other access. The app does not filter or hide workshops itself. The server also copies the team's members into the participants when a workshop is planned with a team. Alternative considered: the app sends one request per member. Rejected, because a failure halfway would leave a workshop with some of its participants.

**D2 — The server contract the app needs.**
Paths are relative to the coach API version 1. The exact shapes are to be agreed with the server repository; the app keeps them in one place per model so they can be adjusted.

| Need | Request | Response |
|---|---|---|
| Coaches to pick from | `GET /coaches/` | `id`, `name`, `email` for each coach |
| Teams the signed-in coach reaches | `GET /teams/` | `id`, `name`, number of members for each team |
| Plan a workshop with a team | `POST /workshops/` with `team` (id of an existing team) or `team_name` (name of a team to create) | the planned workshop |
| The list of workshops | `GET /workshops/` | only workshops the signed-in coach is assigned to |
| Team of one workshop, with members | `GET /workshops/<id>/team/` | `id`, `name`, the number of workshops it is attached to, and for each member `id`, `first_name`, `last_name`, `email`; none when the workshop has no team |
| Add a member | `POST /teams/<id>/members/` with `first_name`, `last_name`, `email` | the member |
| Rename a team | `PATCH /teams/<id>/` with `name` | the team |
| Delete a team | `DELETE /teams/<id>/` | empty response |
| Remove a member | `DELETE /teams/<id>/members/<member_id>/` | empty response |
| Add a supporting coach | `POST /workshops/<id>/supporting_coaches/` with `coach` (id) | the workshop's coaches |
| Remove a supporting coach | `DELETE /workshops/<id>/supporting_coaches/<coach_id>/` | empty response |
| Leave a workshop | `DELETE /workshops/<id>/supporting_coaches/me/` (the signed-in coach leaves) | empty response |
| Hand over the primary role | `PUT /workshops/<id>/primary_coach/` with `coach` (id of a supporting coach) | the workshop's coaches |

Every workshop the server returns carries these additions to its existing fields:

- `team`: id and name, or none.
- `primary_coach`: id and name.
- `supporting_coaches`: list of id and name.
- `is_primary`: true when the signed-in coach is the workshop's primary coach.

Three rules sit on the server:

- **Existing workshops.** The account that planned a workshop is its primary coach.
- **One member per email address.** A member whose email address already belongs to a member of the team is refused.
- **One role per coach.** A coach who is already the primary coach cannot be added as a supporting coach.

**D3 — Models.**
A team has an id, a name and its members. A member has an id, a first name, a last name and an email address. A coach has an id and a name. The workshop model gains its team (id and name, or none), its primary coach, its supporting coaches, and whether the signed-in coach is the primary coach. Reading a workshop stays tolerant of missing new fields, so a workshop without them still loads.

**D4 — New data loaders follow the existing pattern and accept a client for tests.**
Team and coach data get their own loaders, built like the existing ones and wired in `main.dart`. They, and the workshop loader, take the HTTP client as an optional constructor argument, so their requests can be tested with a mock client. The other existing loaders create their client internally and are not changed.

**D5 — Where the app changes.**
- **Planning dialog:** one row to choose the team: none, an existing team, or a new team with a name.
- **Workshop details:** a team section with the team's name, its members, adding and removing members, and renaming and deleting the team. A coaches section with the primary coach and the supporting coaches. Adding and removing supporting coaches, handing over the primary role, and deleting the workshop are offered only when the signed-in coach is the primary coach. Leaving the workshop is offered only to a supporting coach.
- **Workshop list:** a workshop in which the coach is only a supporting coach is marked, and cannot be deleted by swiping.
- **Navigation:** unchanged. There is no teams screen.
- **Strings:** every new text is added in English and German.

**D6 — Members are picked from contacts or typed in.**
The add-member dialog offers the coach's contacts by name and email, as the add-participant dialog does, and also accepts a typed name and email address. Before sending, the app compares the email address with the members it has loaded, so an existing member is reported immediately.

**D7 — The local workshop cache is cleared when a coach signs out.**
The local workshop cache is not tied to a coach. With shared workshops, a second coach signing in on the same device could otherwise see cached workshops they are not assigned to, until the next successful load. The cache is therefore emptied when the signed-in coach changes. This affects native platforms only, because the web build has no cache.

**D8 — Product rules confirmed while this change was planned.**
These rules follow from the agreed model. They were not discussed one by one during the exploration, and the product owner confirmed them together while this change was planned:

- A workshop can be planned without a team.
- Every coach assigned to a workshop may change its team's members and its other details.
- Only the primary coach deletes a workshop, changes its supporting coaches, or hands over the primary role.
- The primary role can be handed over, so that a workshop always has exactly one primary coach whom the app can offer these actions.

**D9 — Deleting a team keeps its workshops, and a supporting coach leaves on their own.**
Deleting a team removes it from every workshop it was attached to. Those workshops stay, without a team, and keep their participants, because participants are copies of the team's members taken when the workshop was planned. The app asks for confirmation before deleting a team and states how many workshops the team is attached to. A supporting coach leaves through a request that names no coach, because the app has no id for the signed-in coach. The product owner confirmed that the workshops of a deleted team stay.

## Risks / Trade-offs

- [The app depends on a server contract that does not exist yet] → The app's new loaders are built and unit-tested against the contract with a mock client. Trying the whole flow needs the server.
- [A team created while planning could be left without a workshop] → The app never creates a team on its own. It asks the server to create the team in the same request that plans the workshop, and the server should create both or neither.
- [A coach removed as a supporting coach keeps seeing a workshop until the next successful load] → The list is loaded again whenever the app starts and can be refreshed; the server already refuses the details.
- [A workshop without new fields from an older server is shown without team and coaches] → The primary-only actions are then not offered, because the app cannot tell who the primary coach is.
- [Deleting a team changes every workshop it was attached to] → The app asks for confirmation and states the number of workshops affected. Their participants are copies and stay unchanged.
- [The project does not build with current Flutter] → Fixing that is a separate change; until then the checks of the tasks cannot run on the whole project.

## Migration Plan

1. The server adds the endpoints and fields first. Fields are added, none is removed, and existing workshops get their planner as primary coach.
2. The app is released after that. An older version of the app ignores the new fields.
3. Rollback: revert the app. The server keeps the new fields, which older app versions do not read.

## Open Questions

None. The two questions that were open are answered: a supporting coach can leave a workshop on their own, and a team can be renamed and deleted.
