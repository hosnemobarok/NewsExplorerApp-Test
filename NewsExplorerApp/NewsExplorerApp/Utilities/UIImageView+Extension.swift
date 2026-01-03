//
//  UIImageView+Extension.swift
//  NewsExplorerApp
//
//  Created by Md Hosne Mobarok on 1/2/26.
//


import Foundation
import UIKit
import ObjectiveC

extension UIImageView {
    
    private static var taskKey = "ImageViewTaskKey"
    
    private var currentUrl: URL? {
        get {
            return objc_getAssociatedObject(self, &UIImageView.taskKey) as? URL
        }
        set {
            objc_setAssociatedObject(self, &UIImageView.taskKey, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
        }
    }
    
    func loadImage(from urlString: String?, placeholder: UIImage? = nil) {
        self.image = placeholder
        
        guard let urlString = urlString, let url = URL(string: urlString) else {
            return
        }
        
        if let previousUrl = currentUrl {
            ImageCacheManager.shared.cancelLoad(from: previousUrl)
        }
        
        currentUrl = url
        
        ImageCacheManager.shared.loadImage(from: url) { [weak self] image in
            guard let self = self, self.currentUrl == url else { return }
            
            DispatchQueue.main.async {
                UIView.transition(with: self, duration: 0.25, options: .transitionCrossDissolve, animations: {
                    self.image = image ?? placeholder
                }, completion: nil)
            }
        }
    }
}
