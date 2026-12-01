import SwiftUI
import Notion

struct ContentView: View {
    @State private var practices: [NotionPractice] = []
    @State private var errorMessage: String?
    @State private var isLoading = true
    @State private var isSearching = false
    @State private var searchText = ""
    @FocusState private var searchFieldFocused: Bool

    private let columns = [
        GridItem(.flexible(), spacing: 12),
    ]

    private var filteredPractices: [NotionPractice] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else { return practices }
        return practices.filter { $0.name.localizedStandardContains(query) }
    }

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
                        VStack(alignment: .leading, spacing: 12) {
                            if filteredPractices.isEmpty {
                                ContentUnavailableView {
                                    Label("Nenhum card encontrado", systemImage: "magnifyingglass")
                                } description: {
                                    Text("Tente pesquisar por outro nome.")
                                }
                            } else {
                                LazyVGrid(columns: columns, spacing: 12) {
                                    ForEach(filteredPractices) { practice in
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
                    .scrollDismissesKeyboard(.interactively)
                    .safeAreaInset(edge: .top, spacing: 0) {
                        if isSearching {
                            searchBar
                                .padding(.horizontal)
                                .padding(.vertical, 8)
                                .background(.bar)
                                .transition(.move(edge: .top).combined(with: .opacity))
                        }
                    }
                }
            }
            .navigationTitle("Instruções")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        withAnimation(.snappy) {
                            isSearching = true
                        }
                        focusSearchField()
                    } label: {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 21, weight: .semibold))
                            .foregroundStyle(.black)
                    }
                    .accessibilityLabel("Pesquisar")
                }
            }
        }
        .task {
            await load()
        }
    }

    private var searchBar: some View {
        HStack(spacing: 12) {
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.black)

                TextField("Pesquisar por nome", text: $searchText)
                    .focused($searchFieldFocused)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .submitLabel(.search)

                if !searchText.isEmpty {
                    Button {
                        searchText = ""
                        searchFieldFocused = true
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.black)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 14)
            .frame(height: 40)
            .background(Capsule().fill(Color.secondary.opacity(0.12)))

            Button("Cancelar") {
                closeSearch()
            }
            .foregroundStyle(.black)
        }
    }

    private func focusSearchField() {
        Task { @MainActor in
            try? await Task.sleep(for: .milliseconds(150))
            searchFieldFocused = true
        }
    }

    private func closeSearch() {
        withAnimation(.snappy) {
            isSearching = false
            searchText = ""
        }
        searchFieldFocused = false
    }

    private func load() async {
        guard let token = ProcessInfo.processInfo.environment["BEARER_TOKEN"],
              !token.isEmpty else {
            errorMessage = "Defina BEARER_TOKEN em Edit Scheme → Run → Arguments → Environment Variables."
            isLoading = false
            return
        }

        isLoading = true
        do {
            let client = NotionClient(bearerToken: token)
            practices = try await client.fetchPages(ofType: NotionPractice.self)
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
