//
//  NewsRepositoryProtocol.swift
//  NewsExplorerApp
//
//  Created by Md Hosne Mobarok on 1/2/26.
//

import Foundation

protocol NewsRepositoryProtocol {
    func fetchNews(
        query: String,
        completion: @escaping (Result<[Article], NetworkError>) -> Void
    )
}
