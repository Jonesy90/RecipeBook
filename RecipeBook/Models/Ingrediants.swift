//
//  Ingrediants.swift
//  RecipeBook
//
//  Created by Michael Jones on 09/12/2026.
//

import Foundation
import SwiftData

@Model
class Ingrediants {
    var name: String
    var quanity: Double
    var unit: String
    
    /// Marks the variable as a relationship with another model. It tells SwiftData that this propery is connected to another matching property on a related @Model. This is so SwiftData can keep both ends of the relationship insync and enforce certain rules.
    @Relationship(inverse: \Recipe.ingediants) var receipe: Recipe?
    
    init(name: String, quanity: Double, unit: String, receipe: Recipe? = nil) {
        self.name = name
        self.quanity = quanity
        self.unit = unit
    }
}
