//
//  CategoryView.swift
//  FoundationFinalProject
//
//  Created by Found on 24/11/26.
//

import SwiftUI
import Notion

/// Tela separada só das categorias. O toque abre a leitura filtrada do assunto.
struct CategoryView: View {
    @State private var categories: [NotionCategory] = []
    @State private var errorMessage: String?
    @State private var isLoading = true

    var body: some View {
        NavigationStack {
            Group {
                if let errorMessage {
                    ContentUnavailableView {
                        Label("Não foi possível carregar", systemImage: "exclamationmark.triangle")
                    } description: {
                        Text(errorMessage)
                    }
                } else if isLoading && categories.isEmpty {
                    ProgressView("Carregando…")
                } else if categories.isEmpty {
                    ContentUnavailableView {
                        Label("Sem categorias", systemImage: "square.grid.2x2")
                    } description: {
                        Text("Ainda não há categorias no Notion.")
                    }
                } else {
                    List(categories) { category in
                        NavigationLink {
                            CategoryPracticeView(category: category)
                        } label: {
                            CategoryRowView(category: category)
                        }
                        .buttonStyle(.plain)
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Categorias")
        }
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
            categories = try await client.fetchPages(ofType: NotionCategory.self)
            errorMessage = nil
        } catch {
            errorMessage = error.localizedDescription
            print("Falha ao buscar categorias: \(error)")
        }
        isLoading = false
    }
}
