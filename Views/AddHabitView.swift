import SwiftUI

struct AddHabitView: View {
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var habitStore: HabitStore

    @State private var habitName = ""
    @State private var selectedColor = Color.habitColors[0]
    @State private var showingNameError = false

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Habit Name")
                        .font(.headline)
                        .foregroundColor(.primary)

                    TextField("Enter habit name", text: $habitName)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .onSubmit {
                            validateAndSave()
                        }

                    if showingNameError {
                        Text("Please enter a habit name")
                            .font(.caption)
                            .foregroundColor(.red)
                            .transition(.opacity)
                    }
                }
                .padding(.horizontal)

                VStack(alignment: .leading, spacing: 16) {
                    Text("Theme Color")
                        .font(.headline)
                        .foregroundColor(.primary)
                        .padding(.horizontal)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 16) {
                            ForEach(Color.habitColors, id: \.self) { color in
                                Circle()
                                    .fill(color)
                                    .frame(width: 44, height: 44)
                                    .overlay(
                                        Circle()
                                            .stroke(Color.primary, lineWidth: selectedColor == color ? 3 : 0)
                                    )
                                    .scaleEffect(selectedColor == color ? 1.1 : 1.0)
                                    .animation(.spring(response: 0.3, dampingFraction: 0.7), value: selectedColor)
                                    .onTapGesture {
                                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                            selectedColor = color
                                        }
                                    }
                            }
                        }
                        .padding(.horizontal)
                    }
                }

                Spacer()

                // Preview
                VStack(spacing: 12) {
                    Text("Preview")
                        .font(.headline)
                        .foregroundColor(.secondary)

                    HabitPreviewCard(name: habitName.isEmpty ? "Habit Name" : habitName, color: selectedColor)
                }
                .padding(.horizontal)

                Spacer()
            }
            .padding(.top)
            .navigationTitle("New Habit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        validateAndSave()
                    }
                    .fontWeight(.semibold)
                    .disabled(habitName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }

    private func validateAndSave() {
        let trimmedName = habitName.trimmingCharacters(in: .whitespacesAndNewlines)

        if trimmedName.isEmpty {
            withAnimation(.easeInOut(duration: 0.3)) {
                showingNameError = true
            }
            return
        }

        habitStore.addHabit(name: trimmedName, color: selectedColor)
        presentationMode.wrappedValue.dismiss()
    }
}

struct HabitPreviewCard: View {
    let name: String
    let color: Color

    var body: some View {
        VStack(spacing: 12) {
            // Mock dot matrix
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 2), count: 7), spacing: 2) {
                ForEach(0..<35, id: \.self) { index in
                    Rectangle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(width: 12, height: 12)
                        .cornerRadius(2)
                }
            }
            .frame(maxHeight: 100)

            VStack(spacing: 4) {
                HStack {
                    Image(systemName: "flame.fill")
                        .foregroundColor(.orange)
                        .font(.caption)

                    Text("0")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.secondary)

                    Spacer()
                }

                HStack {
                    Text(name)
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
        .frame(width: 160)
    }
}

struct AddHabitView_Previews: PreviewProvider {
    static var previews: some View {
        AddHabitView()
            .environmentObject(HabitStore(context: PersistenceController.preview.container.viewContext))
    }
}