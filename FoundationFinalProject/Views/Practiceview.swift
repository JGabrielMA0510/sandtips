//
//  Practiceview.swift
//  FoundationFinalProject
//
//  Created by Found on 24/11/26.
//

import SwiftUI

struct Practiceview: View {
    let practice: NotionPractice

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                if let image = practice.image {
                    AsyncImage(url: image) { phase in
                        switch phase {
                        case .success(let image):
                            image.resizable().scaledToFill()
                        default:
                            Color.secondary.opacity(0.1)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 220)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }

                Text(practice.name)
                    .font(.title2)
                    .fontWeight(.semibold)

                if !practice.descricao.isEmpty {
                    Text(practice.descricao)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                readingSection("Texto principal", text: practice.textoPrincipal)
                readingSection("Benefícios", text: practice.beneficios)
                readingSection("Consequências", text: practice.consequencias)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
        }
        .navigationTitle(practice.name)
        .navigationBarTitleDisplayMode(.inline)
    }

    @ViewBuilder
    private func readingSection(_ title: String, text: String) -> some View {
        if !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            VStack(alignment: .leading, spacing: 8) {
                Text(title)
                    .font(.headline)
                Text(text)
                    .font(.body)
                    .foregroundStyle(.secondary)
            }
        }
    }
}
