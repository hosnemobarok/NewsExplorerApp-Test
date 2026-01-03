//
//  ImageCacheManager.swift
//  NewsExplorerApp
//
//  Created by Md Hosne Mobarok on 1/2/26.
//

import Foundation
import UIKit

class ImageCacheManager {
    
    static let shared = ImageCacheManager()
    private let cache = NSCache<NSString, UIImage>()
    private var loadingResponses = [URL: [(UIImage?) -> Void]]()
    
    private init() {
        cache.totalCostLimit = 50 * 1024 * 1024
    }
    
    func loadImage(from url: URL, completion: @escaping (UIImage?) -> Void) {
        if let cachedImage = cache.object(forKey: url.absoluteString as NSString) {
            completion(cachedImage)
            return
        }
        
        if loadingResponses[url] != nil {
            loadingResponses[url]?.append(completion)
            return
        } else {
            loadingResponses[url] = [completion]
        }
        
        let task = URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            guard let self = self else { return }
            
            let completionHandlers = self.loadingResponses[url] ?? []
            self.loadingResponses[url] = nil
            
            if let data = data, let image = UIImage(data: data) {
                self.cache.setObject(image, forKey: url.absoluteString as NSString)
                
                DispatchQueue.main.async {
                    for handler in completionHandlers {
                        handler(image)
                    }
                }
            } else {
                DispatchQueue.main.async {
                    for handler in completionHandlers {
                        handler(nil)
                    }
                }
            }
        }
        task.resume()
    }
    
    func cancelLoad(from url: URL) {
        loadingResponses[url] = nil
    }
    
    func clearCache() {
        cache.removeAllObjects()
    }
}
