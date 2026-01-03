//
//  NewsCoordinator.swift
//  NewsExplorerApp
//
//  Created by Md Hosne Mobarok on 1/2/26.
//

import UIKit
import Foundation

class NewsCoordinator: Coordinator {
    
    var childCoordinators = [Coordinator]()
    var navigationController: UINavigationController

    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    func start() {
        let viewModel = NewsListViewModel()
        let newsVC = NewsListViewController(viewModel: viewModel)
        navigationController.pushViewController(newsVC, animated: true)
    }
}
