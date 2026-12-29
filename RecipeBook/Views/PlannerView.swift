//
//  PlannerView.swift
//  RecipeBook
//
//  Created by Michael Jones on 28/12/2026.
//


import SwiftUI
import SwiftData

struct PlannerView: View {
    @Environment(\.modelContext) var modelContext
    
    @Query private var meals: [PlannedMeal]
    @Query(sort: \Recipe.title, order: .forward) private var recipes: [Recipe]
    
    let daysAsString = [
        "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"
    ]
    
    /// Looks up and returns the first PlannedMeal in the meals array that matches the given day index. If no meal is planned for that day, it returns nil.
    /// - Parameter day: An Int parameter which corresponds to the index for Monday to Sunday.
    /// - Returns: A property of PlannedMeal (optional).
    private func meal(for day: Int) -> PlannedMeal? {
        /// Scans the meals array and finds the first element where the day property is equal to the input day.
        return meals.first(where: { $0.day.rawValue == day })
    }
    
    /// Takes the recipe passed in and checks if a meal exists for that day. If so, it will replace the Recipe with a new one otherwise a new PlannedMeal will be created and added to the modelContext.
    /// - Parameters:
    ///   - recipe: A Recipe type.
    ///   - day: Day of the week.
    private func assign(for recipe: Recipe, on day: Int) {
        if let exisitingMeal = meal(for: day) {
            exisitingMeal.recipe = recipe
        } else {
            guard let weekday = Weekday(rawValue: day) else {
                /// Handles error or assert during development.
                assertionFailure("Invalid Day: \(day)")
                return
            }
            
            let newPlannedMeal = PlannedMeal(day: weekday, recipe: recipe)
            modelContext.insert(newPlannedMeal)
        }
    }
    
    private func clear(for recipe: Recipe, on day: Int) {
        // TODO: Write a clear function. It takes a day number. If there's a meal for that day, delete it with modelContext.delete. Setting its recipe to nil would also work, but deleting leaves no empty records behind.
        if let deleteMeal = meal(for: day) {
            modelContext.delete(deleteMeal)
        }
    }
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(0..<7, id: \.self) { day in
                    Menu {
                        ForEach(recipes, id: \.id) { recipe in
                            Button(String(recipe.title)) {
                                assign(for: recipe, on: day)
                            }
                            
                            Divider()
                            
                            Button(role: .destructive) {
                                clear(for: recipe, on: day)
                            }
                        }
                        
                    } label: {
                        HStack {
                            Text("\(daysAsString[day])")
                            Spacer()
                            Text(meal(for: day)?.recipe?.title ?? "Choose...")
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Planned Meals")
        }
    }
}

#Preview {
    PlannerView()
}
