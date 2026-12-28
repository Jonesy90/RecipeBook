//
//  PlannedMeal.swift
//  RecipeBook
//
//  Created by Michael Jones on 28/12/2026.
//

import Foundation
import SwiftData

// TODO: Create the `PlannedMeal` model (day number plus optional recipe) and register it with the container

@Model
class PlannedMeal {
    var id = UUID()
    var dayNumber = 1
    var recipe: Recipe?
    
    init(id: UUID = UUID(), dayNumber: Int = 1, recipe: Recipe? = nil) {
        self.id = id
        self.dayNumber = dayNumber
        self.recipe = recipe
    }
}
