//
//  Practice.swift
//  FoundationFinalProject
//
//  Created by Found on 17/11/26.
//

import Foundation
import Notion

@NotionPage("Practice")
struct NotionPractice: Identifiable {
    @NotionProperty("imagem") var image: URL?
    @NotionTitleProperty("nome") var name: String
    @NotionProperty("descricao") var descricao: String
}
