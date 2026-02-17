//
//  RegisterView.swift
//  Swifter
//
//  Created by Johan Perez on 2/17/26.
//

import SwiftUI

struct RegisterView: View {
    // Recuperamos el router del Environment
    @Environment(AuthRouter.self) private var router
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Pantalla de Registro")
                .font(.title)
            
            Button("Terminar y volver al Login (Pop to Root)") {
                router.popToRoot()
            }
            .buttonStyle(.borderedProminent)
            
            Button("Volver atrás paso a paso (Pop)") {
                router.navigateBack()
            }
            .tint(.secondary)
        }
        .navigationTitle("Registro")
        .navigationBarBackButtonHidden(false) // SwiftUI pone el botón "Atrás" automáticamente
    }
}
