import SwiftUI
import CoreData

struct ContentView: View {
    @EnvironmentObject var habitStore: HabitStore

    var body: some View {
        NavigationView {
            HomeView()
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
            .environmentObject(HabitStore(context: PersistenceController.preview.container.viewContext))
    }
}