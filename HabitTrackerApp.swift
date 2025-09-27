import SwiftUI
import CoreData

@main
struct HabitTrackerApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .environmentObject(HabitStore(context: persistenceController.container.viewContext))
        }
    }
}