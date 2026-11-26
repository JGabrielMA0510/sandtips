//
//  CategoryPracticeView.swift
//  FoundationFinalProject
//
//  Created by Found on 24/11/26.
//

import SwiftUI

struct CategoryPracticeView: View {
    let category: NotionCategory

    @State private var practices: [NotionPractice] = []
    @State private var errorMessage: String?
    @State private var isLoading = true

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
                List {
                    Section {
                        Text("Leitura sobre \(category.name)")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    Section {
                        ForEach(practices) { practice in
                            NavigationLink {
                                Practiceview(practice: practice)
                            } label: {
                                PracticeRowView(practice: practice)
                            }
                        }
                    }
                }
            }
        }
        .navigationTitle(category.name)
        .task {
            await load()
        }
    }

    private func load() async {
        isLoading = true
        do {
            practices = try await APIService.shared.fetchPractices(categoryID: category.id)
            errorMessage = nil
        } catch {
            errorMessage = error.localizedDescription
            print("Falha ao buscar praticas: \(error)")
        }
        isLoading = false
    }
}
