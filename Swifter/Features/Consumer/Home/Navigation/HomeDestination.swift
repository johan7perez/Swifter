//
//  HomeDestination.swift
//  Swifter
//
//  Created by Johan Perez on 2/17/26.
//

import Foundation

// Definimos a dónde podemos navegar dentro del tab de Inicio
enum HomeDestination: Hashable {
    case restaurantDetail(name: String)
    case mealDetail(mealName: String)
}
