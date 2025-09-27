import CoreData
import SwiftUI
import Foundation

@MainActor
class HabitStore: ObservableObject {
    @Published var habits: [Habit] = []

    private let viewContext: NSManagedObjectContext

    init(context: NSManagedObjectContext) {
        self.viewContext = context
        fetchHabits()
    }

    // MARK: - Core Operations

    func addHabit(name: String, color: Color) {
        let newHabit = Habit(context: viewContext)
        newHabit.id = UUID()
        newHabit.name = name
        newHabit.colorHex = color.toHex()
        newHabit.createdDate = Date()

        save()
        fetchHabits()
    }

    func deleteHabit(_ habit: Habit) {
        viewContext.delete(habit)
        save()
        fetchHabits()
    }

    func toggleCompletion(for habit: Habit, on date: Date) {
        let calendar = Calendar.current
        let targetDate = calendar.startOfDay(for: date)

        // Find existing completion record for this date
        if let existingRecord = getCompletionRecord(for: habit, on: targetDate) {
            existingRecord.isCompleted.toggle()
        } else {
            // Create new completion record
            let newRecord = CompletionRecord(context: viewContext)
            newRecord.id = UUID()
            newRecord.date = targetDate
            newRecord.isCompleted = true
            newRecord.habit = habit
            habit.addToCompletions(newRecord)
        }

        save()
        fetchHabits()
    }

    // MARK: - Query Methods

    func getCompletionStatus(for habit: Habit, on date: Date) -> Bool {
        let calendar = Calendar.current
        let targetDate = calendar.startOfDay(for: date)

        return getCompletionRecord(for: habit, on: targetDate)?.isCompleted ?? false
    }

    func getCurrentStreak(for habit: Habit) -> Int {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        var currentDate = today
        var streak = 0

        // Check if today is completed first
        if !getCompletionStatus(for: habit, on: currentDate) {
            return 0
        }

        // Count consecutive completed days backwards from today
        while getCompletionStatus(for: habit, on: currentDate) {
            streak += 1
            guard let previousDay = calendar.date(byAdding: .day, value: -1, to: currentDate) else {
                break
            }
            currentDate = previousDay
        }

        return streak
    }

    func getCompletionRate(for habit: Habit) -> Double {
        let calendar = Calendar.current
        let daysSinceCreation = calendar.dateComponents([.day], from: habit.wrappedCreatedDate, to: Date()).day ?? 0

        guard daysSinceCreation > 0 else { return 0.0 }

        let completedDays = habit.completionArray.filter { $0.isCompleted }.count
        return Double(completedDays) / Double(daysSinceCreation + 1)
    }

    func getTotalCompletions(for habit: Habit) -> Int {
        return habit.completionArray.filter { $0.isCompleted }.count
    }

    func getLongestStreak(for habit: Habit) -> Int {
        let calendar = Calendar.current
        let sortedCompletions = habit.completionArray
            .filter { $0.isCompleted }
            .sorted { $0.wrappedDate < $1.wrappedDate }

        guard !sortedCompletions.isEmpty else { return 0 }

        var longestStreak = 1
        var currentStreak = 1

        for i in 1..<sortedCompletions.count {
            let previousDate = sortedCompletions[i-1].wrappedDate
            let currentDate = sortedCompletions[i].wrappedDate

            if calendar.dateComponents([.day], from: previousDate, to: currentDate).day == 1 {
                currentStreak += 1
                longestStreak = max(longestStreak, currentStreak)
            } else {
                currentStreak = 1
            }
        }

        return longestStreak
    }

    func getDatesForLast35Days() -> [Date] {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        var dates: [Date] = []

        for i in 0..<35 {
            if let date = calendar.date(byAdding: .day, value: -i, to: today) {
                dates.append(date)
            }
        }

        return dates.reversed() // Show oldest to newest
    }

    // MARK: - Private Methods

    private func fetchHabits() {
        let request: NSFetchRequest<Habit> = Habit.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \Habit.createdDate, ascending: true)]

        do {
            habits = try viewContext.fetch(request)
        } catch {
            print("Error fetching habits: \(error)")
        }
    }

    private func save() {
        do {
            try viewContext.save()
        } catch {
            print("Error saving context: \(error)")
        }
    }

    private func getCompletionRecord(for habit: Habit, on date: Date) -> CompletionRecord? {
        let calendar = Calendar.current
        let targetDate = calendar.startOfDay(for: date)

        return habit.completionArray.first { record in
            calendar.isDate(record.wrappedDate, inSameDayAs: targetDate)
        }
    }
}