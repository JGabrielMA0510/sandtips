import SwiftUI

@main
struct FoundationFinalProjectApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                ContentView()
                    .tabItem {
                        Label("Instruções", systemImage: "book.fill")
                    }

                CategoryView()
                    .tabItem {
                        Label("Categorias", systemImage: "square.grid.2x2.fill")
                    }
            }
        }
    }
}
