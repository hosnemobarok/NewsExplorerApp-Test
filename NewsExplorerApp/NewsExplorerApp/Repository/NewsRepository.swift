//
//  NewsRepository.swift
//  NewsExplorerApp
//
//  Created by Md Hosne Mobarok on 1/2/26.
//

import Foundation

final class NewsRepository: NewsRepositoryProtocol {

    func fetchNews(query: String, completion: @escaping (Result<[Article], NetworkError>) -> Void) {
        
        let urlString = AppConfiguration.apiBaseURLString + AppConfiguration.Endpoints.everything +
            "?q=\(query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "apple")" +
            "&from=2025-12-30" +
            "&to=2025-12-31" +
            "&sortBy=popularity" +
            "&apiKey=\(AppConfiguration.apiKey)"
        
        let request = APIRequest(urlString: urlString)
        
        NetworkManager.shared.fetch(
            request,
            model: NewsResponse.self
        ) { result in
            switch result {
            case .success(let response):
                completion(.success(response.articles))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}
