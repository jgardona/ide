# Feature Specification: Cartoon Small Icon

**Feature Branch**: `enhancement/small-application-icon`

**Created**: 2027-01-02

**Status**: Implemented in 1.2.0

**Input**: User description: "We need to enhance the small icon of this project. This icon is hard to see. I think we can make it more cartoonish. Generate 3 propositions for me to look."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Find Spartan at a glance (Priority: P1)

A user looking for Spartan in the application menu, taskbar or window switcher spots it at once by a bold, cartoon-style helmet.

**Why this priority**: This is the problem reported: the small icon is hard to see.

**Independent Test**: Install the IDE and look at the menu entry, taskbar and title bar in a light and a dark theme.

**Acceptance Scenarios**:

1. **Given** Spartan is installed, **When** the user opens the application menu, **Then** the icon shows a helmet whose crest, body and face opening are each distinct.
2. **Given** a dark or a light desktop theme, **When** the icon is shown, **Then** its outline stands out from the background.
3. **Given** the smallest icon size, **When** it is shown, **Then** it is still recognizable as a Spartan helmet.

### User Story 2 - Choose the artwork (Priority: P1)

The maintainer compares three candidates with the current icon, at real sizes, and picks one before it replaces anything.

**Why this priority**: The choice gates the rest of the work.

**Independent Test**: Open [concepts/comparison.png](concepts/comparison.png).

**Acceptance Scenarios**:

1. **Given** the three proposals, **When** the maintainer views them beside the current icon, **Then** each is shown at small and large sizes on light and dark backgrounds.

### Edge Cases

- A high-density display asks for a larger image for the same menu slot: the user must not see the old, hard-to-read art there.
- The desktop keeps a cached copy of the old icon after an upgrade.
- On KDE, a Lazarus launcher can still give Spartan the Lazarus taskbar icon; this is a known limit and not solved here.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: Three distinct cartoon-style proposals MUST be presented for the maintainer to choose from.
- **FR-002**: The chosen icon MUST be original work showing a Spartan (Corinthian) helmet in a red and gold palette.
- **FR-003**: It MUST use flat bright colors, a dark outline and few, large shapes.
- **FR-004**: It MUST replace the current art in every place the application icon appears at small sizes (48 pixels and less).
- **FR-005**: Large sizes, the start-up picture and the About picture MUST keep the current detailed helmet.
- **FR-006**: The icon MUST carry no version number.
- **FR-007**: The new icon MUST come with a release note and a raised version.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: At 16, 24, 32 and 48 pixels, the maintainer can tell crest, helmet and face opening apart on both light and dark backgrounds.
- **SC-002**: The maintainer picks the new icon over the current one at every small size.
- **SC-003**: No small-size application icon still shows the old art after installation.

## Proposals

| Option | Idea | Strength | Weakness |
|--------|------|----------|----------|
| A - Bold profile | The current side view, redrawn chunky with a thick outline | Closest to today's identity and the large art | Thin nose guard gets faint at 16 pixels |
| B - Front face | Front view with two white cartoon eyes | Most character; symmetrical | Furthest from the large art; narrow shape looks smaller |
| C - Red badge | Gold helmet with white crest on a red rounded tile | Strongest contrast on any background | Helmet itself is drawn smaller inside the tile |
| D - Gold yellow | The current small helmet in gold yellow, without the cheek border or crest stripe | Keeps today's shape, much brighter | Thin outline and fine shapes; not cartoon style |

**Chosen**: D, used at 48 pixels and less. The maintainer preferred it over A, B and C, which were the cartoon-style candidates.

## Assumptions

- "Small icon" means 48 pixels and less; larger art stays as it is (FR-005).
- Icons of new user projects and Lazarus file types are out of scope.
