//
//  AppConfiguration.swift
//  NewsExplorerApp
//
//  Created by Md Hosne Mobarok on 1/2/26.
//

//https://newsapi.org/v2/everything?q=apple&from=2025-12-30&to=2025-12-31&sortBy=popularity&apiKey=d48fffb4ba90462eb4b4e8f101d5440a

import Foundation

struct AppConfiguration {

    // MARK: - Environment
    static let environment: AppEnvironment = {
        #if DEBUG
        return .dev
        #elseif QA
        return .qa
        #else
        return .production
        #endif
    }()

    // MARK: - Base URL
    static var apiBaseURLString: String {
        let urlString: String
        switch environment {
        case .dev:
            urlString = "https://newsapi.org/v2" // development mode
        case .qa:
            urlString = "https://newsapi.org/v2"
        case .production:
            urlString = "https://newsapi.org/v2"
        }
        return urlString
    }

    // MARK: - API Key
    static var apiKey: String {
        return "d48fffb4ba90462eb4b4e8f101d5440a"
    }

    // MARK: - Endpoints
    enum Endpoints {
        static let everything = "/everything"
    }
}

