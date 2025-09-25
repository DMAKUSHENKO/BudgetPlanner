import SwiftUI

@main
struct BudgetPlannerApp: App {
    // Подключаем PersistenceController через Environment
    let persistenceController = PersistenceController.shared
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
