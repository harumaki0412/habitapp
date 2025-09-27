import SwiftUI

struct HomeView: View {
    @EnvironmentObject var habitStore: HabitStore
    @State private var showingAddHabit = false

    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(Array(habitStore.habits.enumerated()), id: \.element.wrappedID) { index, habit in
                        NavigationLink(destination: HabitDetailView(habit: habit)) {
                            HabitCardView(habit: habit)
                                .fadeInAnimation(delay: Double(index) * 0.1)
                        }
                        .buttonStyle(ScaleButtonStyle())
                    }
                }
                .padding()
            }
            .navigationTitle("Habits")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAddHabit = true
                    }) {
                        Image(systemName: "plus")
                            .font(.title2)
                            .fontWeight(.semibold)
                    }
                }
            }
            .sheet(isPresented: $showingAddHabit) {
                AddHabitView()
            }
        }
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
            .environmentObject(HabitStore(context: PersistenceController.preview.container.viewContext))
    }
}