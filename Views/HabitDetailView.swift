import SwiftUI

struct HabitDetailView: View {
    let habit: Habit
    @EnvironmentObject var habitStore: HabitStore
    @Environment(\.presentationMode) var presentationMode

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Header with current streak
                VStack(spacing: 8) {
                    Text("\(habitStore.getCurrentStreak(for: habit))")
                        .font(.system(size: 64, weight: .bold, design: .rounded))
                        .foregroundColor(habit.color)

                    Text("Day Streak")
                        .font(.title2)
                        .fontWeight(.medium)
                        .foregroundColor(.secondary)
                }
                .padding(.top)

                // Interactive grid
                VStack(spacing: 16) {
                    HStack {
                        Text("Progress")
                            .font(.title2)
                            .fontWeight(.semibold)
                        Spacer()
                    }

                    HabitGridView(habit: habit, isInteractive: true)
                        .frame(maxHeight: 120)
                }
                .padding(.horizontal)

                // Statistics
                VStack(spacing: 16) {
                    HStack {
                        Text("Statistics")
                            .font(.title2)
                            .fontWeight(.semibold)
                        Spacer()
                    }

                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 16) {
                        StatisticCard(
                            title: "Longest Streak",
                            value: "\(habitStore.getLongestStreak(for: habit))",
                            subtitle: "days",
                            icon: "flame.fill",
                            color: .orange
                        )
                        .fadeInAnimation(delay: 0.1)

                        StatisticCard(
                            title: "Total Days",
                            value: "\(habitStore.getTotalCompletions(for: habit))",
                            subtitle: "completed",
                            icon: "checkmark.circle.fill",
                            color: .green
                        )
                        .fadeInAnimation(delay: 0.2)

                        StatisticCard(
                            title: "Completion Rate",
                            value: "\(Int(habitStore.getCompletionRate(for: habit) * 100))%",
                            subtitle: "overall",
                            icon: "chart.line.uptrend.xyaxis",
                            color: .blue
                        )
                        .fadeInAnimation(delay: 0.3)

                        StatisticCard(
                            title: "Days Active",
                            value: "\(daysSinceCreation)",
                            subtitle: "total",
                            icon: "calendar",
                            color: .purple
                        )
                        .fadeInAnimation(delay: 0.4)
                    }
                }
                .padding(.horizontal)

                // Recent activity timeline
                if !recentCompletions.isEmpty {
                    VStack(spacing: 16) {
                        HStack {
                            Text("Recent Activity")
                                .font(.title2)
                                .fontWeight(.semibold)
                            Spacer()
                        }

                        LazyVStack(spacing: 8) {
                            ForEach(recentCompletions.prefix(7), id: \.wrappedID) { completion in
                                TimelineRowView(completion: completion, habitColor: habit.color)
                            }
                        }
                    }
                    .padding(.horizontal)
                }

                Spacer(minLength: 100)
            }
        }
        .navigationTitle(habit.wrappedName)
        .navigationBarTitleDisplayMode(.large)
    }

    private var daysSinceCreation: Int {
        Calendar.current.dateComponents([.day], from: habit.wrappedCreatedDate, to: Date()).day ?? 0
    }

    private var recentCompletions: [CompletionRecord] {
        habit.completionArray
            .filter { $0.isCompleted }
            .sorted { $0.wrappedDate > $1.wrappedDate }
    }
}

struct StatisticCard: View {
    let title: String
    let value: String
    let subtitle: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(color)
                    .font(.title3)
                Spacer()
            }

            VStack(alignment: .leading, spacing: 2) {
                HStack {
                    Text(value)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                    Spacer()
                }

                HStack {
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Spacer()
                }
            }

            HStack {
                Text(title)
                    .font(.footnote)
                    .fontWeight(.medium)
                    .foregroundColor(.secondary)
                Spacer()
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.secondarySystemBackground))
        )
    }
}

struct TimelineRowView: View {
    let completion: CompletionRecord
    let habitColor: Color

    var body: some View {
        HStack(spacing: 12) {
            Circle()
                .fill(habitColor)
                .frame(width: 8, height: 8)

            VStack(alignment: .leading, spacing: 2) {
                Text(DateFormatter.fullDate.string(from: completion.wrappedDate))
                    .font(.subheadline)
                    .fontWeight(.medium)

                Text("Completed")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Text(DateFormatter.relativeTime.string(from: completion.wrappedDate))
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 4)
    }
}

extension DateFormatter {
    static let fullDate: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter
    }()

    static let relativeTime: DateFormatter = {
        let formatter = DateFormatter()
        formatter.doesRelativeDateFormatting = true
        formatter.dateStyle = .short
        return formatter
    }()
}

struct HabitDetailView_Previews: PreviewProvider {
    static var previews: some View {
        let context = PersistenceController.preview.container.viewContext
        let habit = Habit(context: context)
        habit.id = UUID()
        habit.name = "Morning Exercise"
        habit.colorHex = "#FF6B6B"
        habit.createdDate = Calendar.current.date(byAdding: .day, value: -30, to: Date()) ?? Date()

        // Add some sample completion records
        for i in 0..<20 {
            let completion = CompletionRecord(context: context)
            completion.id = UUID()
            completion.date = Calendar.current.date(byAdding: .day, value: -i, to: Date()) ?? Date()
            completion.isCompleted = i % 3 != 0 // Complete 2 out of 3 days
            completion.habit = habit
        }

        return NavigationView {
            HabitDetailView(habit: habit)
                .environmentObject(HabitStore(context: context))
        }
    }
}