//
//  Category.swift
//  FoundationFinalProject
//
//  Created by Found on 13/11/26.
//

import Foundation
import Notion

struct Category: Identifiable, Codable, Hashable {
    let id: UUID
    let nome: String
    let icone: String?
}

@NotionPage
struct NotionCategory: Identifiable {
    @NotionTitle("Name") var name: String
    @NotionProperty("Ícone") var icone: String
}
