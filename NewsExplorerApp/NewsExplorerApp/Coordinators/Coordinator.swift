//
//  Coordinator.swift
//  NewsExplorerApp
//
//  Created by Md Hosne Mobarok on 1/2/26.
//

import UIKit
import Foundation

protocol Coordinator {
    
    var childCoordinators: [Coordinator] { get set }
    var navigationController: UINavigationController { get set }
    func start()
}
