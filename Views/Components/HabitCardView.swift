import SwiftUI

struct HabitCardView: View {
    let habit: Habit
    @EnvironmentObject var habitStore: HabitStore

    var body: some View {
        VStack(spacing: 12) {
            // Dot matrix grid
            HabitGridView(habit: habit, isInteractive: false)
                .frame(maxHeight: 100)

            // Habit name and streak
            VStack(spacing: 4) {
                HStack {
                    Image(systemName: "flame.fill")
                        .foregroundColor(.orange)
                        .font(.caption)

                    Text("\(habitStore.getCurrentStreak(for: habit))")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.secondary)

                    Spacer()
                }

                HStack {
                    Text(habit.wrappedName)
                        .font(.headline)
                        .fontWeight(.medium)
                        .foregroundColor(.primary)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)

                    Spacer()
                }
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.secondarySystemBackground))
                .shadow(color: .black.opacity(0.1), radius: 4, x: 0, y: 2)
        )
        .contentShape(Rectangle())
        .accessibilityElement(children: .combine)
        .accessibilityLabel(habit.wrappedName)
        .accessibilityValue("Current streak: \(habitStore.getCurrentStreak(for: habit)) days")
        .accessibilityHint("Tap to view habit details")
    }
}

struct HabitCardView_Previews: PreviewProvider {
    static var previews: some View {
        let context = PersistenceController.preview.container.viewContext
        let habit = Habit(context: context)
        habit.id = UUID()
        habit.name = "Morning Exercise"
        habit.colorHex = "#FF6B6B"
        habit.createdDate = Date()

        return VStack {
            HabitCardView(habit: habit)
                .frame(width: 160)
                .environmentObject(HabitStore(context: context))

            HabitCardView(habit: habit)
                .frame(width: 160)
                .environmentObject(HabitStore(context: context))
                .preferredColorScheme(.dark)
        }
        .padding()
    }
}