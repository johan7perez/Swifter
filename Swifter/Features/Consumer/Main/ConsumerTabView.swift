//
//  ConsumerTabView.swift
//  Swifter
//
//  Created by Johan Perez on 2/17/26.
//

import SwiftUI

struct ConsumerTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Inicio", systemImage: "house.fill")
                }
            
            ProfileView()
                .tabItem {
                    Label("Perfil", systemImage: "person.fill")
                }
        }
        // Opcional: Personalizar el color del TabBar
        .tint(.orange)
    }
}
