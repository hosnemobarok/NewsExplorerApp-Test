//
//  AppCoordinator.swift
//  NewsExplorerApp
//
//  Created by Md Hosne Mobarok on 1/2/26.
//

import UIKit
import Foundation

class AppCoordinator: Coordinator {
    
    var childCoordinators = [Coordinator]()
    var navigationController: UINavigationController
    var window: UIWindow

    init(window: UIWindow) {
        self.window = window
        self.navigationController = UINavigationController()
    }

    func start() {
        let newsCoordinator = NewsCoordinator(navigationController: navigationController)
        childCoordinators.append(newsCoordinator)
        newsCoordinator.start()
        
        window.rootViewController = navigationController
        window.makeKeyAndVisible()
    }
}
