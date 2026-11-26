//
//  Category.swift
//  FoundationFinalProject
//
//  Created by Found on 13/11/26.
//

import Foundation
import Notion

@NotionPage("Category")
struct NotionCategory: Identifiable {
    @NotionTitleProperty("nome") var name: String
    @NotionRelationIDs("instruction") var instructionIDs: [UUID]
}
