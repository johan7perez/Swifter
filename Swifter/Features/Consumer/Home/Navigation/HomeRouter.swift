//
//  HomeRouter.swift
//  Swifter
//
//  Created by Johan Perez on 2/17/26.
//

import SwiftUI
import Observation

@Observable
final class HomeRouter {
    var path = NavigationPath()
    
    func navigate(to destination: HomeDestination) {
        path.append(destination)
    }
    
    func navigateBack() {
        if !path.isEmpty { path.removeLast() }
    }
    
    func popToRoot() {
        path.removeLast(path.count)
    }
}
