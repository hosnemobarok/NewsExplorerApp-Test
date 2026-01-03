//
//  NewsListViewModel.swift
//  NewsExplorerApp
//
//  Created by Md Hosne Mobarok on 1/2/26.
//

import Foundation

final class NewsListViewModel {
    
    // MARK: - Properties
    private let repository: NewsRepositoryProtocol
    
    private(set) var articles: [Article] = []
    var filteredArticles: [Article] = []
    
    var onUpdate: (() -> Void)?
    var onError: ((String) -> Void)?
    var onLoading: ((Bool) -> Void)?
    
    private var currentQuery: String = "apple"
    
    // MARK: - Init
    init(repository: NewsRepositoryProtocol = NewsRepository()) {
        self.repository = repository
    }
    
    // MARK: - Fetch News
    func fetchNews(query: String? = nil) {
        
        if let q = query {
            currentQuery = q.isEmpty ? "apple" : q
        }
        
        onLoading?(true)
        
        repository.fetchNews(query: currentQuery) { [weak self] result in
            DispatchQueue.main.async {
                self?.onLoading?(false)
                
                switch result {
                case .success(let articles):
                    self?.articles = articles
                    self?.filteredArticles = articles
                    self?.onUpdate?()
                    
                case .failure(let error):
                    self?.onError?(error.localizedDescription)
                }
            }
        }
    }
    
    // MARK: - Helpers
    func article(at index: Int) -> Article {
        filteredArticles[index]
    }
    
    var numberOfArticles: Int {
        filteredArticles.count
    }
}


// MARK: - Filter by author extension -
extension NewsListViewModel {
    func filterByAuthor(_ authorQuery: String?) {
        
        guard let query = authorQuery, !query.isEmpty else {
            filteredArticles = articles
            onUpdate?()
            return
        }
        
        filteredArticles = articles.filter { $0.author?.lowercased().contains(query.lowercased()) ?? false }
        onUpdate?()
    }
}
