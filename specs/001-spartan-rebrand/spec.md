# Feature Specification: Spartan Rebrand

**Feature Branch**: `feature/spartan-project`

**Created**: 2027-01-01

**Status**: Draft

**Input**: User description: "1 - Rename this project to Spartan. 2 - Mention and give credits to Lazarus and Unleashed Pascal. 3 - Create a new thumbnail, icon and about dialog image based on a Corinthian helmet, with a red and golden palette. This project will be called Spartan (because of the Greek Spartans). 4 - Put in the constitution that on every bugfix and new spec the thumbnail and about dialog image need to be updated."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - The IDE presents itself as Spartan (Priority: P1)

A developer starts the IDE and reads the name Spartan wherever the product names itself: window
title, start-up screen, About dialog, welcome window and desktop launcher.

**Why this priority**: The new name is the core of the request and has value even with the old
artwork.

**Independent Test**: Install, start and open About; no screen calls the product "Unleashed
Pascal IDE" except in the credits.

**Acceptance Scenarios**:

1. **Given** an installed IDE, **When** it starts, **Then** the window title and start-up screen say Spartan.
2. **Given** an existing installation with settings, **When** the renamed version starts, **Then** settings, recent projects and installed packages are still there.
3. **Given** the About dialog, **When** the version is copied, **Then** the copied text names Spartan.

---

### User Story 2 - Spartan has its own helmet artwork (Priority: P2)

A user recognizes Spartan by a Corinthian helmet in red and gold on the application icon, the
thumbnail (start-up screen and README header) and the About dialog image.

**Why this priority**: It gives the project a visible identity and depends on the name.

**Independent Test**: Look at the taskbar, the start-up screen, the README and About.

**Acceptance Scenarios**:

1. **Given** the IDE is running, **When** the user looks at the taskbar and window icons, **Then** they show the helmet.
2. **Given** the About dialog, **When** it opens, **Then** the image shows the helmet and the name Spartan, and the version details are readable over it.
3. **Given** the smallest icon size, **When** it is shown, **Then** the helmet is still recognizable.

---

### User Story 3 - Origins are credited (Priority: P2)

A user or contributor can see that Spartan is built on Lazarus and Unleashed Pascal.

**Why this priority**: Both projects did the work Spartan stands on, and their licenses require
their notices to be kept.

**Independent Test**: Read the About dialog and the README.

**Acceptance Scenarios**:

1. **Given** the About dialog, **When** the user reads it, **Then** Lazarus and Unleashed Pascal are named as the base of Spartan, with their web addresses.
2. **Given** the README, **When** a visitor reads the top section, **Then** both projects are credited and linked.
3. **Given** the source tree, **When** it is compared with the previous version, **Then** no copyright notice, license or contributor entry has been removed.

---

### User Story 4 - The artwork follows every release (Priority: P3)

A maintainer finishing a spec or a bug fix is required by the constitution to update the
thumbnail and About image together with the version.

**Why this priority**: It is a rule for later work and needs the artwork to exist first.

**Independent Test**: Read the constitution, then raise the version once and follow the rule.

**Acceptance Scenarios**:

1. **Given** the constitution, **When** a maintainer reads the quality gates, **Then** updating the thumbnail and About image is one of them.
2. **Given** a finished bug fix, **When** the IDE is built, **Then** the thumbnail and About image show the same helmet artwork with the new version number on it.

### Edge Cases

- The helmet must remain visible on both light and dark taskbars and themes.
- A stock Lazarus installed on the same machine must remain separate from Spartan.
- An existing desktop launcher made with the old instructions keeps working.
- Two branches that each update the images conflict at merge; the images are produced again from the version chosen at merge.
- An image that does not match the built version must be detected before release.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: Every place where users see the product name MUST use "Spartan". Component and IDE package names, source files, folders and the repository name MUST NOT change.
- **FR-002**: The language and compiler MUST still be called Unleashed Pascal.
- **FR-003**: An existing installation MUST keep its settings, projects and packages after the rename.
- **FR-004**: The About dialog and README MUST credit Lazarus and Unleashed Pascal, with links.
- **FR-005**: All existing copyright notices, licenses and contributor lists MUST be kept.
- **FR-006**: Application icon, thumbnail and About image MUST be new original work showing a Corinthian helmet in a red and gold palette.
- **FR-007**: The icons MUST be provided in every size the current ones are, and be recognizable at the smallest.
- **FR-008**: Text over the About image, including the version details, MUST be readable.
- **FR-009**: The maintainer MUST approve the artwork before it replaces the current images.
- **FR-010**: The constitution MUST require that each implemented spec and each fixed bug redraws the version number on the thumbnail and About image, in the same change as the version. The artwork itself stays the same and the application icon carries no number.
- **FR-011**: The two images MUST be produced from the artwork and the project version without hand editing, and a check MUST fail when their version number differs from the project version.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: No screen shows "Unleashed Pascal IDE" as the product name.
- **SC-002**: Lazarus and Unleashed Pascal are each found within one click of opening About, and on the first screen of the README.
- **SC-003**: Settings and recent projects survive the update in 100% of tried installations.
- **SC-004**: The maintainer identifies the helmet at the smallest icon size on light and dark backgrounds.
- **SC-005**: Every release after this one has images that match its version.

## Assumptions

- The product name is "Spartan"; "Pascal IDE" may appear as a description beside it.
- "Thumbnail" means the start-up screen picture that also heads the README.
- The artwork is drawn for this project and uses no third-party images. It is distinct from the Lazarus and Unleashed Pascal logos.
- Icons that new user projects and Lazarus file types receive are out of scope.
- The project version, and the Lazarus version shown beside it, keep working as today. The rename ships as a MINOR release (1.1.0) because nothing stored becomes incompatible.
- The README statement about running beside a stock Lazarus stays true.
