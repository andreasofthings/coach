# Spec Delta

## Purpose

Defines who is responsible for a workshop and who may see it: one primary coach, optional supporting coaches, and no one else.

## ADDED Requirements

### Requirement: The coach who plans a workshop is its primary coach
The system SHALL make the coach who plans a workshop its primary coach.

#### Scenario: Workshop planned
- **WHEN** a coach plans a workshop
- **THEN** that coach is the workshop's primary coach

### Requirement: Every workshop has exactly one primary coach
The system SHALL give every workshop exactly one primary coach, who is responsible for it.

#### Scenario: Workshop planned before this change
- **WHEN** a workshop that was planned before this change exists
- **THEN** the coach who planned it is its primary coach

### Requirement: A workshop shows its coaches
The system SHALL show, in a workshop's details, who its primary coach and its supporting coaches are.

#### Scenario: Coaches shown
- **WHEN** a coach assigned to a workshop opens its details
- **THEN** the primary coach is shown by name and marked as the primary coach
- **AND** every supporting coach is shown by name

### Requirement: A workshop can have supporting coaches
The system SHALL allow a workshop to have any number of supporting coaches, including none.

#### Scenario: No supporting coach yet
- **WHEN** a coach plans a workshop and adds no supporting coach
- **THEN** the workshop has no supporting coach

### Requirement: The primary coach adds a supporting coach
The system SHALL allow only the primary coach of a workshop to add a supporting coach, chosen from a list of coaches showing name and email address.

#### Scenario: Supporting coach added
- **WHEN** the primary coach adds a coach from the list of coaches as a supporting coach
- **THEN** that coach is a supporting coach of the workshop
- **AND** that coach can see the workshop from then on

#### Scenario: Not offered to a supporting coach
- **WHEN** a supporting coach opens the workshop's coaches
- **THEN** adding a supporting coach is not offered

### Requirement: The primary coach removes a supporting coach
The system SHALL allow only the primary coach of a workshop to remove a supporting coach.

#### Scenario: Supporting coach removed
- **WHEN** the primary coach removes a supporting coach from the workshop
- **THEN** that coach is no longer a supporting coach of the workshop
- **AND** that coach can no longer see the workshop

#### Scenario: Not offered to a supporting coach
- **WHEN** a supporting coach opens the workshop's coaches
- **THEN** removing a supporting coach is not offered

### Requirement: A supporting coach can leave a workshop
The system SHALL allow a supporting coach to stop being a supporting coach of a workshop.

#### Scenario: Supporting coach leaves
- **WHEN** a supporting coach leaves the workshop
- **THEN** that coach is no longer a supporting coach of the workshop
- **AND** that coach can no longer see the workshop

#### Scenario: Not offered to the primary coach
- **WHEN** the primary coach opens the workshop's coaches
- **THEN** leaving the workshop is not offered

### Requirement: The primary role can be handed over
The system SHALL allow the primary coach of a workshop to hand the primary role to one of its supporting coaches.

#### Scenario: Role handed over
- **WHEN** the primary coach hands the primary role to a supporting coach
- **THEN** that supporting coach becomes the primary coach
- **AND** the former primary coach becomes a supporting coach

### Requirement: Only assigned coaches can see a workshop
The system SHALL allow only the primary and the supporting coaches of a workshop to see it, its team and its participants.

#### Scenario: Assigned coach opens the workshop
- **WHEN** a coach who is the primary or a supporting coach of a workshop opens it
- **THEN** its details, its team and its participants are shown

#### Scenario: Other coach
- **WHEN** a coach who is neither the primary nor a supporting coach of a workshop looks for it
- **THEN** the workshop, its team and its participants are not shown to that coach

### Requirement: The workshop list shows only assigned workshops
The system SHALL show a coach only the workshops that coach is assigned to in the list of workshops.

#### Scenario: Own list
- **WHEN** a coach opens the list of workshops
- **THEN** it shows every workshop in which that coach is the primary or a supporting coach
- **AND** it shows no other workshop

### Requirement: The workshop list marks supporting roles
The system SHALL mark, in the list of workshops, every workshop in which the coach is only a supporting coach.

#### Scenario: Supporting workshop marked
- **WHEN** a coach opens the list of workshops
- **THEN** each workshop in which the coach is only a supporting coach is marked as such

### Requirement: Only the primary coach deletes a workshop
The system SHALL allow only the primary coach of a workshop to delete it.

#### Scenario: Primary coach deletes
- **WHEN** the primary coach deletes the workshop
- **THEN** the workshop no longer appears for any coach

#### Scenario: Not offered to a supporting coach
- **WHEN** a supporting coach views the workshop
- **THEN** deleting the workshop is not offered

### Requirement: Assigned coaches share the other rights on a workshop
The system SHALL give every coach assigned to a workshop the same rights to change its details, apart from the rights of the primary coach.

#### Scenario: Supporting coach adds a session
- **WHEN** a supporting coach adds a session to the workshop
- **THEN** the session is saved
- **AND** it is shown to every coach assigned to the workshop
