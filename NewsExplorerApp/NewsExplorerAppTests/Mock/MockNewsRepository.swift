//
//  MockNewsRepository.swift
//  NewsExplorerAppTests
//
//  Created by Md Hosne Mobarok on 1/2/26.
//

import Foundation
@testable import NewsExplorerApp

final class MockNewsRepository: NewsRepositoryProtocol {
    
    var result: Result<[Article], NetworkError>?
    
    func fetchNews(query: String, completion: @escaping (Result<[Article], NetworkError>) -> Void) {
        if let result = result {
            completion(result)
        }
    }
}

// MARK: Test Article Model  extension -
extension Article {
    static func mock(
        author: String? = "John Doe"
    ) -> Article {
        Article(
            source: Source(id: nil, name: "Test Source"),
            author: author,
            title: "Test Title",
            description: "Test Description",
            url: "https://example.com",
            urlToImage: nil,
            publishedAt: "2025-12-30",
            content: "Test Content"
        )
    }
}
