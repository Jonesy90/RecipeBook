//
//  PlannedMeal.swift
//  RecipeBook
//
//  Created by Michael Jones on 28/12/2026.
//

import Foundation
import SwiftData

enum Weekday: Int, CaseIterable {
    case monday = 0, tuesday, wednesday, thursday, friday, saturday, sunday
}

@Model
class PlannedMeal {
    var id = UUID()
    private var rawDay: Int = Weekday.monday.rawValue
    var day: Weekday {
        get { Weekday(rawValue: rawDay)! }
        set { rawDay = newValue.rawValue }
    }
    @Relationship(deleteRule: .nullify, inverse: \Recipe.self) var recipe: Recipe?
    
    init(id: UUID = UUID(), day: Weekday, recipe: Recipe? = nil) {
        self.id = id
        self.rawDay = day.rawValue
        self.recipe = recipe
    }
}
