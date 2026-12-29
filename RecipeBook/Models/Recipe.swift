//
//  Recipe.swift
//  RecipeBook
//
//  Created by Michael Jones on 09/12/2026.
//

import Foundation
import SwiftData

@Model
class Recipe: Identifiable {
    var id = UUID()
    var title: String
    var category: Categories?
    var steps: String
    var createdAt: Date
    
    /// This is a property attribute provided by SwiftData.
    /// It tells the persistence framework (SwiftData) to store this property using 'external storage'.
    /// For large binary data (e.g., photos, videos or audio), it's more efficient to store the data separately from the main entity record to avoid bloating the database.
    /// The 'externalStorage' parameter means the actual contents of this property will be placed in a separate location (usually somewhere on disk), and only reference to it is stored within the main record.
    @Attribute(.externalStorage) var photo: Data?
    
    /// A property wrapped from SwiftData that marks the variable as a relationship with another model. It tells SwiftData that this property connects to one or more other model objects.
    /// The 'cascade' parameter specifies that if the parent object (in this case it is Recipe), all related Ingrediants objects in this relationship will also be deleted automatically.
    @Relationship(deleteRule: .cascade) var ingediants: [Ingrediants] = []
    @Relationship(deleteRule: .nullify, inverse: \PlannedMeal.recipe) var plannedMeal: [PlannedMeal] = []
    
    init(title: String, category: Categories? = nil, steps: String, createdAt: Date, photo: Data? = nil, ingrediants: [Ingrediants]) {
        self.title = title
        self.category = category
        self.steps = steps
        self.createdAt = createdAt
        self.photo = photo
        self.ingediants = ingrediants
    }
    
    static let example = Recipe(title: "Recipe 01", category: nil, steps: "Cook then eat the food", createdAt: Date.now, ingrediants: [Ingrediants(name: "Milk", quanity: 2, unit: "cups")])
}
