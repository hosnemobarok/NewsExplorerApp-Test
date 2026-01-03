//
//  NewsListViewModelTests.swift
//  NewsExplorerAppTests
//
//  Created by Md Hosne Mobarok on 1/2/26.
//

import XCTest
@testable import NewsExplorerApp

final class NewsListViewModelTests: XCTestCase {
    
    private var viewModel: NewsListViewModel!
    private var mockRepository: MockNewsRepository!
    
    override func setUp() {
        super.setUp()
        mockRepository = MockNewsRepository()
        //viewModel = NewsListViewModel(repository: mockRepository)
    }
    
    override func tearDown() {
        viewModel = nil
        mockRepository = nil
        super.tearDown()
    }
    
    // MARK: - Fetch News Success
    func testFetchNewsSuccess() {
        
        let articles = [
            Article.mock(author: "Alice"),
            Article.mock(author: "Bob")
        ]
        
        mockRepository.result = .success(articles)
        
        let expectation = expectation(description: "onUpdate called")
        
        viewModel.onUpdate = {
            expectation.fulfill()
        }
        
        viewModel.fetchNews(query: "apple")
        
        waitForExpectations(timeout: 1)
        XCTAssertEqual(viewModel.numberOfArticles, 2)
        XCTAssertEqual(viewModel.article(at: 0).author, "Alice")
    }
    
    // MARK: - Fetch News Failure
    func testFetchNewsFailure() {
        // Given
        let error = NSError(domain: "TestError", code: 0)
        mockRepository.result = .failure(error as! NetworkError)
        
        let expectation = expectation(description: "onError called")
        
        viewModel.onError = { message in
            XCTAssertFalse(message.isEmpty)
            expectation.fulfill()
        }
        
        viewModel.fetchNews(query: "apple")
        
        waitForExpectations(timeout: 1)
    }
    
    // MARK: - Loading State
    func testLoadingState() {
        let articles = [Article.mock()]
        mockRepository.result = .success(articles)
        
        let expectation = expectation(description: "loading toggled")
        expectation.expectedFulfillmentCount = 2
        
        viewModel.onLoading = { _ in
            expectation.fulfill()
        }
        
        viewModel.fetchNews()
        
        waitForExpectations(timeout: 1)
    }
    
    // MARK: - Filter By Author
    func testFilterByAuthor() {
        let articles = [
            Article.mock(author: "Alice"),
            Article.mock(author: "Bob"),
            Article.mock(author: "Alice Smith")
        ]
        
        mockRepository.result = .success(articles)
        
        let fetchExpectation = expectation(description: "fetch complete")
        viewModel.onUpdate = {
            fetchExpectation.fulfill()
        }
        
        viewModel.fetchNews()
        waitForExpectations(timeout: 1)
        
        viewModel.filterByAuthor("alice")
        
        XCTAssertEqual(viewModel.numberOfArticles, 2)
    }
    
    // MARK: - Empty Filter Resets List
    func testEmptyFilterResetsArticles() {
        let articles = [
            Article.mock(author: "Alice"),
            Article.mock(author: "Bob")
        ]
        
        mockRepository.result = .success(articles)
        
        let expectation = expectation(description: "fetch complete")
        viewModel.onUpdate = {
            expectation.fulfill()
        }
        
        viewModel.fetchNews()
        waitForExpectations(timeout: 1)
        
        viewModel.filterByAuthor(nil)
        
        XCTAssertEqual(viewModel.numberOfArticles, 2)
    }
}
