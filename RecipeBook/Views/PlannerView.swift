//
//  PlannerView.swift
//  RecipeBook
//
//  Created by Michael Jones on 28/12/2026.
//

// TODO: Build `PlannerView`: seven rows, one per day. Each shows the day name and the chosen recipe (or "Choose…").
// TODO: Tapping a row lets the user pick a recipe or clear the day

import SwiftUI
import SwiftData

struct PlannerView: View {
    @Environment(\.modelContext) var modelContext
    @Query private var meals: [PlannedMeal]
    
    let daysAsString = [
        "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"
    ]
    
    private func meal(for day: Int) -> PlannedMeal? {
        // TODO: A helper function that takes a day number and returns an optional PlannedMeal, using first(where:) on the query results.
        return meals.first(where: { $0.day == day })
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
