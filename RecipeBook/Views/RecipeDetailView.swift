//
//  RecipeDetailView.swift
//  RecipeBook
//
//  Created by Michael Jones on 09/12/2026.
//

import SwiftUI
import SwiftData

struct RecipeDetailView: View {
    var recipe: Recipe
    
    var body: some View {
        List {
            Section("Category") {
                Text(recipe.category)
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
                Text(recipe.steps)
            }
        }
    }
}

#Preview {
    RecipeDetailView(recipe: .example)
}
