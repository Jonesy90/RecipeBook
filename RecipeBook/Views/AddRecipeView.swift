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
    
    var foodCategories = [String]()
    
    @State private var title = String()
    @State private var category = String()
    @State private var steps = String()
    
    @State private var ingrediantName = String()
    @State private var ingrediantQuanity = Double()
    @State private var ingrediantUnit = String()
    
    @State private var ingrediants = [Ingrediants]()
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Title") {
                    TextField("Recipe Title", text: $title)
                }
                
                Section("Category") {
                    //TODO: Setup as a PickerView
                    List {
                        
                    }
                    
                }
                
                Section("Steps") {
                    //TODO: Setup as a multi-line Textfield.
                    TextEditor(text: $steps)
                }
                
                Section("Ingrediants") {
                    List {
                        ForEach(ingrediants, id: \.self) { ingrediant in
                            HStack {
                                Text(ingrediant.name)
                                Spacer()
                                Text(String(ingrediant.quanity))
                                Text(ingrediant.unit)
                            }
                        }
                        
                        Button {
                            let newIngrediant = Ingrediants(name: "Test", quanity: 2, unit: "cups")
                            ingrediants.append(newIngrediant)
                        } label: {
                            Label("Add", systemImage: "plus")
                        }

                    }
                }
            }
            .navigationTitle("Add New Recipe")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(role: .confirm) {
                        let newRecipe = Recipe(title: title, category: category, steps: steps, createdAt: Date.now, ingrediants: ingrediants)
                        modelContext.insert(newRecipe)
                        
                        dismiss()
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
