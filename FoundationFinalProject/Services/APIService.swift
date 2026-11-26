//
//  APIService.swift
//  FoundationFinalProject
//
//  Camada única de acesso aos dados.
//
//  As telas não conhecem NotionClient, filtros nem token: elas chamam só
//  este serviço. Quando você trocar o backend (ou ligar o Figma), mexe aqui,
//  não nas views.
//

import Foundation
import Notion

struct APIService {

    static let shared = APIService()

    private init() {}

    enum APIError: LocalizedError {
        case missingToken

        var errorDescription: String? {
            switch self {
            case .missingToken:
                return "Defina BEARER_TOKEN em Edit Scheme → Run → Arguments → Environment Variables."
            }
        }
    }


    func fetchPractices() async throws -> [NotionPractice] {
        let client = try makeClient()
        return try await client.fetchPages(ofType: NotionPractice.self)
    }

    
    func fetchCategories() async throws -> [NotionCategory] {
        let client = try makeClient()
        return try await client.fetchPages(ofType: NotionCategory.self)
    }

    
    func fetchPractices(categoryID: UUID) async throws -> [NotionPractice] {
        let client = try makeClient()
        let filter = NotionFilter.relation("categorias", .contains(categoryID))
        return try await client.fetchPages(
            ofType: NotionPractice.self,
            filter: filter
        )
    }



    private func makeClient() throws -> NotionClient {
        let token = ProcessInfo.processInfo.environment["BEARER_TOKEN"]
        guard let token, !token.isEmpty else {
            throw APIError.missingToken
        }
        return NotionClient(bearerToken: token)
    }
}
