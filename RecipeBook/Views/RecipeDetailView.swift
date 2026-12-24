//
//  RecipeDetailView.swift
//  RecipeBook
//
//  Created by Michael Jones on 09/12/2026.
//

import SwiftUI
import SwiftData

struct RecipeDetailView: View {
    @Bindable var recipe: Recipe
    
    var body: some View {
        List {
            Section("Category") {
                Picker(recipe.category, selection: $recipe.category) {
                    ForEach(categories, id: \.self) { cat in
                        Text(cat).tag(cat)
                    }
                }
            }
            
            Section("Ingredients") {
                ForEach(recipe.ingediants) { ingrediant in
                    HStack {
                        Text(ingrediant.name)
                        
                        Spacer()
                        
                        HStack {
                            Text(String(ingrediant.quanity.formatted()))
                            Text(ingrediant.unit)
                        }
                    }
                }
            }
            
            Section("Steps") {
                TextEditor(text: $recipe.steps)
            }
        }
        .navigationTitle(recipe.title)
    }
}

#Preview {
    RecipeDetailView(recipe: .example)
}
