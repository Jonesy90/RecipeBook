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

    var body: some View {
        NavigationStack {
            List {
                ForEach(0..<6, id: \.self) { day in
                    HStack {
                        Text("\(daysAsString[day])")
                        Spacer()
                        Text(meal(for: day)?.recipe?.title ?? "Choose...")
                            .foregroundStyle(.secondary)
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
