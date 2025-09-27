# Requirements Document

## Introduction

Develop a DotHabit-like habit tracking iOS app using SwiftUI. Provide functionality centered around dot matrix format progress display so users can visually track their daily habits. The goal is to promote habit consistency through a simple and intuitive UI.

## Requirements

### Requirement 1: Home Screen Habit List Display

**User Story:** As a user, I want to see all my habits displayed as cards on the home screen, so that I can quickly view the progress of all my habits at once.

#### Acceptance Criteria

1. WHEN the app launches THEN the system SHALL display a grid layout of habit cards (2 columns)
2. WHEN displaying habit cards THEN each card SHALL show the habit name at the bottom
3. WHEN displaying habit cards THEN each card SHALL show a dot matrix grid representing completion status
4. WHEN displaying habit cards THEN each card SHALL show the current streak count with an appropriate icon
5. WHEN a habit has completed days THEN the system SHALL display filled colored squares in the grid
6. WHEN a habit has incomplete days THEN the system SHALL display empty/gray squares in the grid
7. WHEN displaying the grid THEN the system SHALL show a 7x5 dot matrix (35 days) in a compact format

### Requirement 2: Habit Addition Feature

**User Story:** As a user, I want to add new habits to track, so that I can monitor multiple different behaviors.

#### Acceptance Criteria

1. WHEN the user taps the "+" button THEN the system SHALL navigate to the add habit screen
2. WHEN on the add habit screen THEN the system SHALL provide a text field for habit name input
3. WHEN on the add habit screen THEN the system SHALL provide color selection options for the habit theme
4. WHEN the user saves a new habit THEN the system SHALL add it to the home screen grid
5. WHEN the user saves a new habit THEN the system SHALL initialize it with no completed days

### Requirement 3: Habit Detail Screen Progress Management

**User Story:** As a user, I want to view detailed progress of a specific habit and mark days as complete, so that I can track my consistency over time.

#### Acceptance Criteria

1. WHEN the user taps a habit card THEN the system SHALL navigate to the habit detail screen
2. WHEN on the habit detail screen THEN the system SHALL display the current day count prominently
3. WHEN on the habit detail screen THEN the system SHALL show a timeline view of recent completions
4. WHEN on the habit detail screen THEN the system SHALL provide a calendar view for the current month
5. WHEN the user taps a day in the calendar THEN the system SHALL toggle the completion status for that day
6. WHEN a day is marked complete THEN the system SHALL update the streak count and grid display
7. WHEN on the habit detail screen THEN the system SHALL show statistics (longest streak, total count, completion rate)

### Requirement 4: Data Persistence

**User Story:** As a user, I want my habit data to be saved automatically, so that I don't lose my progress when I close and reopen the app.

#### Acceptance Criteria

1. WHEN the user adds a new habit THEN the system SHALL save it to local storage
2. WHEN the user marks a day as complete/incomplete THEN the system SHALL immediately save the change
3. WHEN the app launches THEN the system SHALL load all previously saved habits and their completion data
4. WHEN the system saves data THEN it SHALL use Core Data or UserDefaults for persistence

### Requirement 5: Visual Design and Usability

**User Story:** As a user, I want the app to have a clean, visually appealing interface that makes tracking habits enjoyable.

#### Acceptance Criteria

1. WHEN displaying habit cards THEN the system SHALL use rounded corners and appropriate spacing
2. WHEN displaying the dot matrix THEN the system SHALL use the habit's theme color for completed days
3. WHEN displaying incomplete days THEN the system SHALL use a light gray color
4. WHEN showing streak counts THEN the system SHALL display them with appropriate icons (fire, water drop, etc.)
5. WHEN the user interacts with the interface THEN the system SHALL provide smooth animations and transitions
6. WHEN displaying the app THEN the system SHALL support both light and dark mode appearances