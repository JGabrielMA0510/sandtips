//
//  Practice.swift
//  FoundationFinalProject
//
//  Created by Found on 17/11/26.
//

import Foundation
import Notion

@NotionPage("practices")
struct NotionPractice: Identifiable {
    @NotionTitleProperty("nome") var name: String
    @NotionProperty("descricao") var descricao: String
    @NotionProperty("texto principal") var textoPrincipal: String
    @NotionProperty("beneficios") var beneficios: String
    @NotionProperty("consequencias") var consequencias: String
    @NotionProperty("imagem") var image: URL?
    @NotionRelationIDs("categorias") var categoriaIDs: [UUID]
}
