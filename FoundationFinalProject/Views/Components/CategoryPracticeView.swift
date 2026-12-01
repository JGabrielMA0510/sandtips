//
//  CategoryPracticeView.swift
//  FoundationFinalProject
//
//  Created by Found on 24/11/26.
//

import SwiftUI
import Notion

struct CategoryPracticeView: View {
    let category: NotionCategory

    @State private var practices: [NotionPractice] = []
    @State private var errorMessage: String?
    @State private var isLoading = true
    private let columns = [GridItem(.flexible(), spacing: 12),]

    var body: some View {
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
                    Text("Ainda não há práticas ligadas a \(category.name) no App.")
                }
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Leitura sobre \(category.name)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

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
                    .padding()
                }
            }
        }
        .navigationTitle(category.name)
        .task {
            await load()
        }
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
            let filter = NotionFilter.relation("categorias", .contains(category.id))
            practices = try await client.fetchPages(
                ofType: NotionPractice.self,
                filter: filter
            )
            errorMessage = nil
        } catch {
            errorMessage = error.localizedDescription
            print("Falha ao buscar praticas: \(error)")
        }
        isLoading = false
    }
}
