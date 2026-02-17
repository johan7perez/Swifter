//
//  LoginView.swift
//  Swifter
//
//  Created by Johan Perez on 2/17/26.
//

import SwiftUI

struct LoginView: View {
    // Inicializamos el router local de este módulo
    @State private var router = AuthRouter()
    
    // Traemos el coordinador global para cuando terminemos el login
    @Environment(AppCoordinator.self) private var appCoordinator
    
    var body: some View {
        // Atamos el stack al 'path' de nuestro router
        NavigationStack(path: $router.path) {
            VStack(spacing: 20) {
                Image(systemName: "lock.shield")
                    .font(.system(size: 60))
                    .foregroundColor(.blue)
                
                Text("Bienvenido")
                    .font(.largeTitle)
                    .bold()
                
                // --- Navegación Global ---
                Button("Iniciar Sesión (Entrar a la app)") {
                    appCoordinator.didLogin()
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                
                // --- Navegación Local (Push) ---
                Button("Crear Cuenta nueva") {
                    router.navigate(to: .register)
                }
                
                Button("Olvidé mi contraseña") {
                    router.navigate(to: .forgotPassword)
                }
            }
            .padding()
            .navigationTitle("Login")
            // Aquí interceptamos el enum y devolvemos la vista correspondiente
            .navigationDestination(for: AuthDestination.self) { destination in
                switch destination {
                case .register:
                    RegisterView()
                        .environment(router) // Pasamos el router para que la siguiente vista pueda navegar
                case .forgotPassword:
                    ForgotPasswordView()
                        .environment(router)
                }
            }
        }
    }
}
