//
//  AuthRouter.swift
//  Swifter
//
//  Created by Johan Perez on 2/17/26.
//

import SwiftUI
import Observation

@Observable
final class AuthRouter {
    // Esta es la fuente de la verdad para nuestro stack de navegación
    var path = NavigationPath()
    
    // Navegar hacia adelante (Push)
    func navigate(to destination: AuthDestination) {
        path.append(destination)
    }
    
    // Volver una pantalla atrás (Pop)
    func navigateBack() {
        if !path.isEmpty {
            path.removeLast()
        }
    }
    
    // Volver a la pantalla inicial del flujo (Pop to Root)
    func popToRoot() {
        path.removeLast(path.count)
    }
}
