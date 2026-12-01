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
                            image
                                .resizable()
                                .clipped()
                        default:
                            Color.secondary.opacity(0.1)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 220)
                    .scaledToFill()
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }

                Text(practice.name)
                    .font(.title2)
                    .fontWeight(.semibold)

                if !practice.descricao.isEmpty {
                    Text(practice.descricao)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.leading)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .fixedSize(horizontal: false, vertical: true)
                }

                readingSection("", text: practice.textoPrincipal)
                readingSection("Benefícios", text: practice.beneficios, systemImage: "plus")
                readingSection("Consequências", text: practice.consequencias, systemImage: "exclamationmark")
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
        }
        .navigationTitle(practice.name)
        .navigationBarTitleDisplayMode(.inline)
    }

    @ViewBuilder
    private func readingSection(_ title: String, text: String, systemImage: String? = nil) -> some View {
        if !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            VStack(alignment: .leading, spacing: 8) {
                if !title.isEmpty {
                    HStack(spacing: 8) {
                        if let systemImage {
                            Image(systemName: systemImage)
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundStyle(.black)
                                .frame(width: 30, height: 30)
                                .background(Color(red: 251/255, green: 178/255, blue: 69/255))
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        }

                        Text(title)
                            .font(.headline)
                    }
                }

                Text(text)
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}
