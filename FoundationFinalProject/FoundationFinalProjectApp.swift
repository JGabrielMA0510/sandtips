import SwiftUI

@main
struct FoundationFinalProjectApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                ContentView()
                    .tabItem {
                        Label("Instruções", systemImage: "document.fill")
                    }

                CategoryView()
                    .tabItem {
                        Label("Categorias", systemImage: "magnifyingglass")
                    }
            
            }
            .tint(.orange)
        }
    }
}
