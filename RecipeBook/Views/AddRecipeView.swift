//
//  AddRecipeView.swift
//  RecipeBook
//
//  Created by Michael Jones on 12/12/2026.
//

import SwiftUI
import SwiftData

struct AddRecipeView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var modelContext
    
    @State private var title = String()
    @State private var category = String()
    @State private var steps = String()
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Title") {
                    TextField("Recipe Title", text: $title)
                }
                
                Section("Category") {
                    //TODO: Setup as a PickerView
                }
                
                Section("Steps") {
                    //TODO: Setup as a multi-line Textfield.
                }
                
                Section("Ingrediants") {
                    //TODO: Add an ingredients section with rows for quantity, unit, and name, plus an "Add Ingredient" button
                }
            }
            .navigationTitle("Add New Recipe")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(role: .confirm) {
                        let newRecipe = Recipe(title: title, category: category, steps: steps, createdAt: Date.now, ingrediants: [])
                        modelContext.insert(newRecipe)
                    }
                    .disabled(title.isEmpty)
                }
                
                ToolbarItem(placement: .cancellationAction) {
                    Button(role: .cancel) {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    AddRecipeView()
}
