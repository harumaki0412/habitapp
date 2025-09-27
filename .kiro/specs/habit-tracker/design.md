# Design Document

## Overview

Implement a DotHabit-like habit tracking app using SwiftUI. Adopt MVVM (Model-View-ViewModel) architecture with Core Data for data persistence and custom view components for reusable UI design.

## Architecture

### MVVM Pattern
- **Model**: Core Data entities (Habit, CompletionRecord)
- **ViewModel**: Data management classes conforming to ObservableObject protocol
- **View**: SwiftUI view components

### Data Flow
```
User Interaction → View → ViewModel → Model (Core Data) → ViewModel → View Update
```

## Components and Interfaces

### 1. Data Models

#### Habit Entity (Core Data)
```swift
@Entity Habit {
    @Attribute var id: UUID
    @Attribute var name: String
    @Attribute var colorHex: String
    @Attribute var createdDate: Date
    @Relationship var completions: Set<CompletionRecord>
}
```

#### CompletionRecord Entity (Core Data)
```swift
@Entity CompletionRecord {
    @Attribute var id: UUID
    @Attribute var date: Date
    @Attribute var isCompleted: Bool
    @Relationship var habit: Habit
}
```

### 2. ViewModels

#### HabitStore (Main ViewModel)
```swift
@MainActor
class HabitStore: ObservableObject {
    @Published var habits: [Habit] = []
    
    func addHabit(name: String, color: Color)
    func toggleCompletion(for habit: Habit, on date: Date)
    func deleteHabit(_ habit: Habit)
    func getCompletionStatus(for habit: Habit, on date: Date) -> Bool
    func getCurrentStreak(for habit: Habit) -> Int
}
```

### 3. View Components

#### HomeView
- Compose main screen with NavigationView
- 2-column card layout with LazyVGrid
- Display each habit with HabitCardView
- Add habits with FloatingActionButton

#### HabitCardView
- Display habit name, streak count, and dot matrix
- Navigate to detail screen on tap
- Contains HabitGridView

#### HabitGridView
- Display 7×5 dot matrix
- Visualize completion status for past 35 days
- Each dot is tappable (detail screen only)

#### HabitDetailView
- Display habit details and statistics
- Monthly calendar view
- Timeline display
- Statistics (streak, completion rate, etc.)

#### AddHabitView
- Habit name input field
- Color picker
- Save/Cancel buttons

## Data Models

### Core Data Stack
```swift
class PersistenceController {
    static let shared = PersistenceController()
    
    lazy var container: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "HabitTracker")
        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Core Data error: \(error)")
            }
        }
        return container
    }()
    
    func save() {
        let context = container.viewContext
        if context.hasChanges {
            try? context.save()
        }
    }
}
```

### Date Handling
- Date calculations using Calendar.current
- Date comparisons considering TimeZone
- Logic for generating past 35 days date array

## Error Handling

### Core Data Errors
- Alert display on data save failure
- Fallback processing on data load failure
- Backup/restore functionality (future extension)

### User Input Validation
- Empty string check for habit names
- Validation of duplicate habit names
- Maximum habit count limit (performance consideration)

### Network Errors (Future)
- Currently local storage only
- Preparation for future cloud sync functionality

## Testing Strategy

### Unit Tests
- HabitStore business logic tests
- Date calculation logic tests
- Data model consistency tests

### UI Tests
- Habit addition flow tests
- Dot matrix tap tests
- Screen transition tests

### Integration Tests
- Core Data integration tests
- ViewModel and View coordination tests

## UI/UX Design Specifications

### Color Scheme
- Preset color palette (approximately 8 colors)
- Light and dark mode support
- Contrast ratios considering accessibility

### Typography
- System font usage
- Dynamic Type support
- Hierarchical font size settings

### Layout
- Layout considering Safe Area
- Support for different screen sizes
- iPad support (future extension)

### Animations
- Fade-in when displaying cards
- Scale animation when tapping dots
- Slide animation during screen transitions

## Performance Considerations

### Memory Management
- Efficient list display with LazyVGrid
- Pagination preparation for large data
- Optimization of unnecessary view updates

### Data Loading
- Core Data operations in background
- UI updates on main thread
- Data caching strategy

## Accessibility

### VoiceOver Support
- Proper accessibilityLabel settings
- Audio descriptions for dot matrix
- Navigation element identification

### Dynamic Type
- Automatic text size adjustment
- Flexible layout response

### Color Accessibility
- Color blindness support
- High contrast mode support