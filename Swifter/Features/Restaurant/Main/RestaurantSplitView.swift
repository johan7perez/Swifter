//
//  RestaurantSplitView.swift
//  Swifter
//
//  Created by Johan Perez on 2/17/26.
//

import SwiftUI

struct RestaurantSplitView: View {
    // Esta variable de estado controla qué se muestra en la pantalla de detalle.
    // Al darle un valor por defecto, evitamos que la pantalla de detalle arranque en blanco en un iPad.
    @State private var selectedMenu: DashboardMenu? = .activeOrders
    
    // Inyectamos nuestro coordinador global
    @Environment(AppCoordinator.self) private var appCoordinator
    
    var body: some View {
        NavigationSplitView {
            // --- COLUMNA 1: BARRA LATERAL (SIDEBAR) ---
            List(DashboardMenu.allCases, id: \.self, selection: $selectedMenu) { menu in
                // NavigationLink con 'value' es la forma Data-Driven de hacerlo en SplitViews
                NavigationLink(value: menu) {
                    Label(menu.rawValue, systemImage: menu.iconName)
                }
            }
            .navigationTitle("Panel de Control")
            
        } detail: {
            // --- COLUMNA 2: DETALLE (DETAIL) ---
            // Reaccionamos al cambio de la variable selectedMenu
            if let selectedMenu {
                DashboardDetailView(menu: selectedMenu)
            } else {
                // Vista de respaldo (Fallback) por si no hay nada seleccionado
                ContentUnavailableView(
                    "Selecciona una opción",
                    systemImage: "sidebar.left",
                    description: Text("Elige una categoría del menú lateral para ver su contenido.")
                )
            }
        }
        // Opcional: Esto fuerza a que en iPad siempre se vea la barra lateral en lugar de ocultarse automáticamente
        // .navigationSplitViewStyle(.balanced)
    }
}
