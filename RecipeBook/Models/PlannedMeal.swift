//
//  PlannedMeal.swift
//  RecipeBook
//
//  Created by Michael Jones on 28/12/2026.
//

import Foundation

// TODO: Create the `PlannedMeal` model (day number plus optional recipe) and register it with the container

struct PlannedMeal {
    var id = UUID()
    var dayNumber = 1
    var recipe: Recipe?
}
