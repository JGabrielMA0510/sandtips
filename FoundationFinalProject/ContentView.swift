import SwiftUI

struct ContentView: View {
    @State private var practices: [NotionPractice] = []
    @State private var errorMessage: String?
    @State private var isLoading = true

    private let columns = [
        GridItem(.flexible(), spacing: 12),
    ]

    var body: some View {
        NavigationStack {
            Group {
                if let errorMessage {
                    ContentUnavailableView {
                        Label("Não foi possível carregar", systemImage: "exclamationmark.triangle")
                    } description: {
                        Text(errorMessage)
                    }
                } else if isLoading && practices.isEmpty {
                    ProgressView("Carregando…")
                } else if practices.isEmpty {
                    ContentUnavailableView {
                        Label("Sem leituras", systemImage: "book.closed")
                    } description: {
                        Text("Ainda não há práticas no App.")
                    }
                } else {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 20) {
                            VStack(alignment: .leading, spacing: 12) {

                                LazyVGrid(columns: columns, spacing: 12) {
                                    ForEach(practices) { practice in
                                        NavigationLink {
                                            Practiceview(practice: practice)
                                        } label: {
                                            PracticeCardView(practice: practice)
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Instruções")
        }
        .task {
            await load()
        }
    }

    private func load() async {
        isLoading = true
        do {
            practices = try await APIService.shared.fetchPractices()
            errorMessage = nil
        } catch {
            errorMessage = error.localizedDescription
            print("Falha ao buscar praticas: \(error)")
        }
        isLoading = false
    }
}

#Preview {
    ContentView()
}
