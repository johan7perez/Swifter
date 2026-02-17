//
//  HomeView.swift
//  Swifter
//
//  Created by Johan Perez on 2/17/26.
//

import SwiftUI

struct HomeView: View {
    @State private var router = HomeRouter()
    
    // Datos simulados para la UI
    let restaurants = ["Empanadas de Pantoja", "Velo Café", "Pizzería Central"]
    
    var body: some View {
        NavigationStack(path: $router.path) {
            List(restaurants, id: \.self) { restaurant in
                Button {
                    // Navegación basada en datos
                    router.navigate(to: .restaurantDetail(name: restaurant))
                } label: {
                    HStack {
                        VStack(alignment: .leading) {
                            Text(restaurant)
                                .font(.headline)
                            Text("Toque para ver el menú")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundColor(.gray)
                    }
                }
                .buttonStyle(.plain)
            }
            .navigationTitle("Inicio")
            // Aquí capturamos las rutas de este Stack específico
            .navigationDestination(for: HomeDestination.self) { destination in
                switch destination {
                case .restaurantDetail(let name):
                    RestaurantDetailView(restaurantName: name)
                        .environment(router)
                case .mealDetail(let mealName):
                    MealDetailView(mealName: mealName)
                        .environment(router)
                }
            }
        }
    }
}

// Vistas secundarias para probar la profundidad del Stack
struct RestaurantDetailView: View {
    @Environment(HomeRouter.self) private var router
    let restaurantName: String
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Menú de \(restaurantName)")
                .font(.title2)
            
            Button("Ver especial de la casa") {
                router.navigate(to: .mealDetail(mealName: "Especial del Chef"))
            }
            .buttonStyle(.bordered)
        }
        .navigationTitle(restaurantName)
    }
}

struct MealDetailView: View {
    @Environment(HomeRouter.self) private var router
    let mealName: String
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Detalle: \(mealName)")
                .font(.largeTitle)
            
            Button("Volver al Inicio (Pop to Root)") {
                router.popToRoot()
            }
            .buttonStyle(.borderedProminent)
        }
        .navigationTitle("Plato")
    }
}
