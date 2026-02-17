//
//  DashboardMenu.swift
//  Swifter
//
//  Created by Johan Perez on 2/17/26.
//

import Foundation

// Conformar a Hashable es obligatorio para usarlo como valor de navegación
enum DashboardMenu: String, CaseIterable, Hashable {
    case activeOrders = "Pedidos Activos"
    case menuManager = "Gestor del Menú"
    case analytics = "Estadísticas"
    case settings = "Configuración"
    
    // Un pequeño helper para los íconos
    var iconName: String {
        switch self {
        case .activeOrders: return "list.bullet.clipboard.fill"
        case .menuManager: return "fork.knife"
        case .analytics: return "chart.bar.fill"
        case .settings: return "gearshape.fill"
        }
    }
}
