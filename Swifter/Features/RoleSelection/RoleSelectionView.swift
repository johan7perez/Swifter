//
//  RoleSelectionView.swift
//  Swifter
//
//  Created by Johan Perez on 2/17/26.
//

import SwiftUI

struct RoleSelectionView: View {
    // Inyectamos nuestro coordinador global para tomar la decisión
    @Environment(AppCoordinator.self) private var appCoordinator
    
    var body: some View {
        VStack(spacing: 40) {
            Text("¿Cómo quieres usar la app hoy?")
                .font(.title)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            VStack(spacing: 20) {
                // Opción 1: Consumidor (Uber Eats)
                Button {
                    appCoordinator.didSelectConsumerRole()
                } label: {
                    RoleCardView(
                        iconName: "bag.fill",
                        title: "Tengo Hambre",
                        description: "Quiero pedir comida a domicilio",
                        color: .orange
                    )
                }
                .buttonStyle(.plain) // Para que no aplique el estilo azul por defecto a toda la tarjeta
                
                // Opción 2: Local (Restaurante)
                Button {
                    appCoordinator.didSelectRestaurantRole()
                } label: {
                    RoleCardView(
                        iconName: "storefront.fill",
                        title: "Soy un Local",
                        description: "Quiero gestionar mis pedidos",
                        color: .green
                    )
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 20)
            
            Spacer()
            
            // Opción para arrepentirse y volver al login
            Button("Cerrar Sesión") {
                appCoordinator.logout()
            }
            .tint(.red)
            .padding(.bottom)
        }
        .padding(.top, 50)
    }
}

// Sub-componente para mantener la vista principal limpia
// Idealmente, esto podría ir en la carpeta Shared/Components si se reutilizara en otro lado.
struct RoleCardView: View {
    let iconName: String
    let title: String
    let description: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 20) {
            Image(systemName: iconName)
                .font(.system(size: 40))
                .foregroundColor(color)
                .frame(width: 60)
            
            VStack(alignment: .leading, spacing: 5) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(.primary)
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(color)
        }
        .padding()
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(15)
        .shadow(color: color.opacity(0.1), radius: 5, x: 0, y: 5)
    }
}
