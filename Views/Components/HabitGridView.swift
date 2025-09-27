import SwiftUI

struct HabitGridView: View {
    let habit: Habit
    let isInteractive: Bool
    @EnvironmentObject var habitStore: HabitStore

    init(habit: Habit, isInteractive: Bool = false) {
        self.habit = habit
        self.isInteractive = isInteractive
    }

    let columns = Array(repeating: GridItem(.flexible(), spacing: 2), count: 7)

    var body: some View {
        LazyVGrid(columns: columns, spacing: 2) {
            ForEach(habitStore.getDatesForLast35Days(), id: \.self) { date in
                DotView(
                    isCompleted: habitStore.getCompletionStatus(for: habit, on: date),
                    color: habit.color,
                    date: date,
                    isInteractive: isInteractive
                ) {
                    if isInteractive {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            habitStore.toggleCompletion(for: habit, on: date)
                        }
                    }
                }
            }
        }
    }
}

struct DotView: View {
    let isCompleted: Bool
    let color: Color
    let date: Date
    let isInteractive: Bool
    let onTap: () -> Void

    @State private var isPressed = false

    var body: some View {
        Rectangle()
            .fill(isCompleted ? color : Color.gray.opacity(0.3))
            .frame(width: 12, height: 12)
            .cornerRadius(2)
            .scaleEffect(isPressed ? 0.8 : 1.0)
            .animation(.easeInOut(duration: 0.1), value: isPressed)
            .onTapGesture {
                if isInteractive {
                    withAnimation(.easeInOut(duration: 0.1)) {
                        isPressed = true
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                        withAnimation(.easeInOut(duration: 0.1)) {
                            isPressed = false
                        }
                    }
                    onTap()
                }
            }
            .accessibilityLabel("\(DateFormatter.dayMonth.string(from: date))")
            .accessibilityValue(isCompleted ? "Completed" : "Not completed")
            .accessibilityAddTraits(isInteractive ? .isButton : [])
    }
}

extension DateFormatter {
    static let dayMonth: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d"
        return formatter
    }()
}

struct HabitGridView_Previews: PreviewProvider {
    static var previews: some View {
        let context = PersistenceController.preview.container.viewContext
        let habit = Habit(context: context)
        habit.id = UUID()
        habit.name = "Morning Exercise"
        habit.colorHex = "#FF6B6B"
        habit.createdDate = Date()

        return VStack {
            HabitGridView(habit: habit, isInteractive: false)
                .padding()
            HabitGridView(habit: habit, isInteractive: true)
                .padding()
        }
        .environmentObject(HabitStore(context: context))
    }
}