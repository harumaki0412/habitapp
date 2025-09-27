# Implementation Plan

- [ ] 1. Set up project structure and Core Data foundation
  - Create new SwiftUI iOS project in Xcode
  - Add Core Data model file with Habit and CompletionRecord entities
  - Set up PersistenceController for Core Data stack
  - _Requirements: 4.1, 4.4_

- [ ] 2. Implement core data models and business logic
- [ ] 2.1 Create Habit and CompletionRecord Core Data entities
  - Define Habit entity with id, name, colorHex, createdDate attributes
  - Define CompletionRecord entity with id, date, isCompleted attributes
  - Set up relationship between Habit and CompletionRecord entities
  - _Requirements: 4.1, 4.2, 4.3_

- [ ] 2.2 Implement HabitStore ViewModel
  - Create HabitStore class conforming to ObservableObject
  - Implement addHabit, toggleCompletion, deleteHabit methods
  - Add getCompletionStatus and getCurrentStreak helper methods
  - Implement Core Data fetch and save operations
  - _Requirements: 2.4, 2.5, 3.6, 4.1, 4.2_

- [ ] 3. Create basic UI structure and navigation
- [ ] 3.1 Implement main app structure
  - Create ContentView as main navigation container
  - Set up NavigationView for screen transitions
  - Inject Core Data context and HabitStore into environment
  - _Requirements: 1.1_

- [ ] 3.2 Create HomeView with basic layout
  - Implement HomeView with LazyVGrid for 2-column layout
  - Add "+" button for navigation to add habit screen
  - Set up basic card placeholders for habits display
  - _Requirements: 1.1, 1.2, 2.1_

- [ ] 4. Implement habit card display components
- [ ] 4.1 Create HabitGridView for dot matrix display
  - Implement 7x5 grid layout using LazyVGrid
  - Create logic to generate past 35 days date array
  - Display completion status with colored/gray squares
  - _Requirements: 1.3, 1.5, 1.6, 1.7_

- [ ] 4.2 Implement HabitCardView component
  - Create card layout with rounded corners and spacing
  - Display habit name at bottom of card
  - Integrate HabitGridView for dot matrix display
  - Add streak count display with appropriate icon
  - Implement tap gesture for navigation to detail screen
  - _Requirements: 1.2, 1.3, 1.4, 5.1, 5.4_

- [ ] 5. Create habit addition functionality
- [ ] 5.1 Implement AddHabitView screen
  - Create form with text field for habit name input
  - Add color picker for theme color selection
  - Implement save and cancel button actions
  - Add input validation for empty habit names
  - _Requirements: 2.2, 2.3, 2.4, 2.5_

- [ ] 5.2 Wire up habit addition navigation
  - Connect "+" button tap to AddHabitView navigation
  - Implement sheet presentation for add habit screen
  - Handle habit creation and return to home screen
  - _Requirements: 2.1, 2.4_

- [ ] 6. Implement habit detail screen and completion tracking
- [ ] 6.1 Create HabitDetailView layout
  - Display current day count prominently
  - Show habit statistics (longest streak, total count, completion rate)
  - Create timeline view for recent completions
  - _Requirements: 3.2, 3.7_

- [ ] 6.2 Add calendar view for monthly completion tracking
  - Implement calendar grid for current month
  - Display completion status for each day
  - Add tap gesture to toggle completion status
  - Update streak count and statistics on completion changes
  - _Requirements: 3.4, 3.5, 3.6_

- [ ] 6.3 Connect habit card navigation to detail screen
  - Implement navigation from HabitCardView to HabitDetailView
  - Pass selected habit data to detail screen
  - _Requirements: 3.1_

- [ ] 7. Add visual polish and animations
- [ ] 7.1 Implement color theming system
  - Create preset color palette for habit themes
  - Apply habit colors to dot matrix and UI elements
  - Ensure proper contrast for light/dark mode
  - _Requirements: 5.2, 5.3, 5.6_

- [ ] 7.2 Add smooth animations and transitions
  - Implement fade-in animations for card display
  - Add scale animation for dot matrix interactions
  - Create smooth slide transitions between screens
  - _Requirements: 5.5_

- [ ] 8. Implement data persistence and app lifecycle
- [ ] 8.1 Ensure proper Core Data integration
  - Test data saving on habit creation and completion changes
  - Verify data loading on app launch
  - Handle Core Data save errors with user feedback
  - _Requirements: 4.1, 4.2, 4.3_

- [ ] 8.2 Add accessibility support
  - Set appropriate accessibilityLabels for all UI elements
  - Provide VoiceOver descriptions for dot matrix
  - Ensure Dynamic Type support for text elements
  - _Requirements: 5.6_