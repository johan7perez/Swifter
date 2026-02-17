//
//  ForgotPasswordView.swift
//  Swifter
//
//  Created by Johan Perez on 2/17/26.
//

import SwiftUI

struct ForgotPasswordView: View {
    @Environment(AuthRouter.self) private var router
    
    var body: some View {
        VStack {
            Text("Recuperar Contraseña")
                .font(.title)
            
            Button("Enviar correo y volver") {
                // Simulamos una acción y volvemos
                router.navigateBack()
            }
            .buttonStyle(.borderedProminent)
        }
        .navigationTitle("Recuperación")
    }
}
