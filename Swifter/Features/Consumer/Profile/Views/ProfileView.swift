//
//  ProfileView.swift
//  Swifter
//
//  Created by Johan Perez on 2/17/26.
//

import SwiftUI

struct ProfileView: View {
    @Environment(AppCoordinator.self) private var appCoordinator
    
    // Estado local para controlar el sheet
    @State private var isShowingSettings = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 30) {
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)
                
                Text("Mi Perfil")
                    .font(.title)
                
                // Abre un modal superpuesto
                Button("Abrir Configuraciones (.sheet)") {
                    isShowingSettings = true
                }
                .buttonStyle(.bordered)
                
                Spacer()
                
                // Acción global: destruye todo este flujo y vuelve al login
                Button("Cerrar Sesión") {
                    appCoordinator.logout()
                }
                .tint(.red)
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .navigationTitle("Perfil")
            // Implementación de la navegación secundaria
            .sheet(isPresented: $isShowingSettings) {
                SettingsSheetView()
                    .presentationDetents([.medium, .large]) // Permite que el modal ocupe media pantalla
            }
        }
    }
}

struct SettingsSheetView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            List {
                Text("Notificaciones")
                Text("Métodos de pago")
                Text("Direcciones guardadas")
            }
            .navigationTitle("Configuración")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Cerrar") {
                        dismiss()
                    }
                }
            }
        }
    }
}
