# Spec Delta

## Purpose

Lets a coach keep a named group of people, a team, on a workshop, so that the group can be reused for later workshops and its members become the participants.

## ADDED Requirements

### Requirement: A workshop is planned with at most one team
The system SHALL allow a coach to attach one team to a workshop while planning it, and SHALL allow a workshop to be planned without a team.

#### Scenario: Workshop planned without a team
- **WHEN** a coach plans a workshop and does not choose a team
- **THEN** the workshop is planned without a team
- **AND** no participants are copied from a team

#### Scenario: Workshop planned with a team
- **WHEN** a coach plans a workshop and chooses a team
- **THEN** the workshop is planned with that team

### Requirement: A team is created while planning a workshop
The system SHALL allow a coach to create a team by entering its name while planning a workshop.

#### Scenario: New team
- **WHEN** a coach chooses to create a team while planning a workshop and enters a name
- **THEN** a team with that name exists
- **AND** the workshop is planned with that team

### Requirement: Only teams reached through assigned workshops can be picked
The system SHALL offer a coach, while planning a workshop, only teams that the coach reaches through a workshop they are assigned to.

#### Scenario: Team choice lists reachable teams only
- **WHEN** a coach opens the team choice while planning a workshop
- **THEN** it offers exactly the teams of the workshops that coach is assigned to
- **AND** it offers no other team

#### Scenario: Coach without a team
- **WHEN** a coach who is assigned to no workshop with a team opens the team choice
- **THEN** no existing team is offered
- **AND** the coach can still create a team

### Requirement: Teams are reached only from inside a workshop
The system SHALL NOT offer a list of teams outside a workshop's details.

#### Scenario: No teams screen
- **WHEN** a coach opens the app's navigation
- **THEN** there is no place that lists teams
- **AND** a team can be opened only from the details of a workshop it is attached to

### Requirement: A workshop shows its team
The system SHALL show the name and the members of a workshop's team in the workshop's details.

#### Scenario: Workshop with a team
- **WHEN** a coach assigned to a workshop with a team opens its details
- **THEN** the team's name is shown
- **AND** each member's name and email address is shown

### Requirement: A coach adds members to the team of a workshop
The system SHALL allow every coach assigned to a workshop to add members to its team, either by picking one of the coach's contacts or by entering a name and an email address.

#### Scenario: Member added from contacts
- **WHEN** a coach assigned to the workshop adds a member by picking one of the coach's contacts
- **THEN** the contact's name and email address appear in the team's members

#### Scenario: Member added by entering details
- **WHEN** a coach assigned to the workshop adds a member by entering a name and an email address
- **THEN** the entered name and email address appear in the team's members

#### Scenario: Email address missing
- **WHEN** a coach tries to add a member without an email address
- **THEN** the member is not added

### Requirement: A coach removes members from the team of a workshop
The system SHALL allow every coach assigned to a workshop to remove members from its team.

#### Scenario: Member removed
- **WHEN** a coach assigned to the workshop removes a member from its team
- **THEN** that member no longer appears in the team's members

### Requirement: A team can be renamed
The system SHALL allow every coach who reaches a team through an assigned workshop to rename it.

#### Scenario: Team renamed
- **WHEN** a coach renames the team of a workshop they are assigned to
- **THEN** the new name is shown in every workshop the team is attached to

### Requirement: A team can be deleted
The system SHALL allow every coach who reaches a team through an assigned workshop to delete it.

#### Scenario: Team deleted
- **WHEN** a coach deletes the team of a workshop they are assigned to
- **THEN** the team no longer exists and is no longer offered when planning a workshop
- **AND** the workshops it was attached to remain, without a team

#### Scenario: Participants kept
- **WHEN** a coach deletes a team
- **THEN** the participants of the workshops it was attached to are unchanged

### Requirement: Team changes are visible to every coach who reaches the team
The system SHALL show the current members of a team to every coach who reaches the team through an assigned workshop.

#### Scenario: Another coach sees the change
- **WHEN** a coach adds or removes a member of a team
- **THEN** every coach who reaches that team through an assigned workshop sees the changed members when they next open one of those workshops

### Requirement: A person is a member of a team only once
The system SHALL NOT add a person to a team when the person's email address already belongs to one of its members.

#### Scenario: Email address already in the team
- **WHEN** a coach tries to add a person whose email address matches that of an existing member, ignoring letter case
- **THEN** the person is not added again
- **AND** the existing member is shown as already in the team

### Requirement: Team members are copied as participants when a workshop is planned
The system SHALL copy the members of a team as the participants of a workshop when the workshop is planned with that team.

#### Scenario: Members copied
- **WHEN** a coach plans a workshop with a team that has members
- **THEN** the workshop's participants are exactly the members of the team at that moment
- **AND** each participant has that member's name and email address

#### Scenario: Team without members
- **WHEN** a coach plans a workshop with a team that has no members
- **THEN** the workshop has no participants

### Requirement: Later team changes leave existing workshops unchanged
The system SHALL NOT change the participants of a workshop that already exists when members are added to or removed from its team.

#### Scenario: Member added after planning
- **WHEN** a member is added to a team after a workshop was planned with that team
- **THEN** the participants of that workshop are unchanged

#### Scenario: Member removed after planning
- **WHEN** a member is removed from a team after a workshop was planned with that team
- **THEN** the removed member is still a participant of that workshop

### Requirement: Participants can be added to a workshop directly
The system SHALL allow every coach assigned to a workshop to add a participant to it directly, without adding that person to the team.

#### Scenario: Participant added directly
- **WHEN** a coach assigned to a workshop adds a participant to it directly
- **THEN** the participant appears among the workshop's participants
- **AND** the team's members are unchanged
