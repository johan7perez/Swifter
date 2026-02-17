//
//  AppCoordinator.swift
//  Swifter
//
//  Created by Johan Perez on 2/17/26.
//

import SwiftUI
import Observation

// 1. Definimos los estados principales de la app
enum AppState {
    case unauthenticated
    case roleSelection
    case consumer
    case restaurant
}

// 2. El Coordinador Global usando la macro @Observable
@Observable
final class AppCoordinator {
    var currentState: AppState = .unauthenticated
    
    // MARK: - Intents de Navegación Global
    
    // Simula un login exitoso
    func didLogin() {
        // Con animación para que la transición entre flujos sea suave
        withAnimation {
            currentState = .roleSelection
        }
    }
    
    func didSelectConsumerRole() {
        withAnimation {
            currentState = .consumer
        }
    }
    
    func didSelectRestaurantRole() {
        withAnimation {
            currentState = .restaurant
        }
    }
    
    func logout() {
        withAnimation {
            currentState = .unauthenticated
        }
    }
}
