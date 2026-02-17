//
//  DashboardDetailView.swift
//  Swifter
//
//  Created by Johan Perez on 2/17/26.
//

import SwiftUI

struct DashboardDetailView: View {
    let menu: DashboardMenu
    @Environment(AppCoordinator.self) private var appCoordinator
    
    var body: some View {
        // En un proyecto real, cada uno de estos 'cases' llamaría a una Vista independiente (Ej: ActiveOrdersView())
        VStack {
            switch menu {
            case .activeOrders:
                VStack(spacing: 20) {
                    Image(systemName: "clock.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.orange)
                    Text("Tienes 3 pedidos pendientes en cocina")
                        .font(.title2)
                }
                
            case .menuManager:
                List {
                    Text("🍕 Pizza Margarita - Disponible")
                    Text("🍔 Hamburguesa Clásica - Agotada")
                    Text("🥗 Ensalada César - Disponible")
                }
                
            case .analytics:
                VStack(spacing: 20) {
                    Text("Ventas de hoy")
                        .font(.headline)
                    Text("$4,500.00")
                        .font(.system(size: 50, weight: .bold))
                        .foregroundColor(.green)
                }
                
            case .settings:
                VStack(spacing: 30) {
                    Text("Horario: 08:00 AM - 10:00 PM")
                    
                    // Aquí conectamos nuestra salida hacia el enrutador raíz
                    Button(role: .destructive) {
                        appCoordinator.logout()
                    } label: {
                        Label("Cerrar Sesión del Local", systemImage: "rectangle.portrait.and.arrow.right")
                    }
                    .buttonStyle(.borderedProminent)
                }
            }
        }
        .navigationTitle(menu.rawValue)
        .navigationBarTitleDisplayMode(.inline)
    }
}
