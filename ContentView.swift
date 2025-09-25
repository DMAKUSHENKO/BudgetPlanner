import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationView {
            DashboardView()
        }
    }
}

#Preview {
    ContentView()
        .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
