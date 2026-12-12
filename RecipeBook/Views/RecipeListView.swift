//
//  RecipeListView.swift
//  RecipeBook
//
//  Created by Michael Jones on 09/12/2026.
//

import SwiftUI
import SwiftData

struct RecipeListView: View {
    @Environment(\.modelContext) var modelContext
    
    @Query(sort: \Recipe.createdAt, order: .forward) private var recipes: [Recipe]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(recipes) { recipe in
                    NavigationLink(value: recipe) {
                        Text(recipe.title)
                    }
                }
            }
            .navigationTitle("Recipe List")
            .navigationDestination(for: Recipe.self) { recipe in
                RecipeDetailView(recipe: recipe)
            }
            .toolbar {
                Button {
                    modelContext.insert(Recipe.example)
                } label: {
                    Label("Add Recipe", systemImage: "plus")
                }
            }
        }
    }
}

#Preview {
    RecipeListView()
}
