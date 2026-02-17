//
//  AppEntry.swift
//  Swifter
//
//  Created by Johan Perez on 2/17/26.
//

import SwiftUI

@main
struct NavigationMasteryApp: App {
    // Inicializamos nuestro coordinador global
    @State private var appCoordinator = AppCoordinator()
    
    var body: some Scene {
        WindowGroup {
            RootView()
                // Lo inyectamos en el Environment para que cualquier vista pueda acceder a él
                // (por ejemplo, para que un botón de "Cerrar sesión" en el perfil pueda llamar a appCoordinator.logout())
                .environment(appCoordinator)
        }
    }
}

// Separar la RootView mantiene el código limpio
struct RootView: View {
    @Environment(AppCoordinator.self) private var appCoordinator
    
    var body: some View {
        Group {
            switch appCoordinator.currentState {
            case .unauthenticated:
                LoginView()
                
            case .roleSelection:
                RoleSelectionView()
                
            case .consumer:
                ConsumerTabView()
                
            case .restaurant:
                // TODO: Reemplazar con RestaurantSplitView
                VStack {
                    Text("🏪 Dashboard del Local")
                    Button("Cerrar Sesión") { appCoordinator.logout() }
                        .tint(.red)
                }
            }
        }
        // Usamos una transición suave al cambiar de flujos principales
        .transition(.opacity)
    }
}
