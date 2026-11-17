import SwiftUI
import Notion

struct ContentView: View {
    
    @State var practices: [NotionPractice] = []
    
    let bearerToken = ProcessInfo.processInfo.environment["BEARER_TOKEN"]!
    
    var body: some View {
        
        List {
            ForEach(practices) { practice in
                PracticeRowView(practice: practice)
            }
        }
        .task {
            do {
                let client = NotionClient(
                    bearerToken: bearerToken
                )
                practices = try await client.fetchPages(ofType: NotionPractice.self)
            } catch {
                print(error)
            }
            
        }
    }
}

#Preview {
    ContentView()
}
