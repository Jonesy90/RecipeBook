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
    
    @State var isShowingAddNewRecipeForm = false
    
    var body: some View {
        NavigationStack {
            // TODO: Show a thumbnail in each list row, with a placeholder icon when there's no photo.
            // TODO: Build the thumbnail as a **reusable view** you can use in more than one place
            List {
                ForEach(recipes) { recipe in
                    NavigationLink(value: recipe) {
                        Text(recipe.title)
                    }
                }
                .onDelete { indexSet in
                    for index in indexSet {
                        let recipe = recipes[index]
                        modelContext.delete(recipe)
                    }
                }
            }
            .navigationTitle("Recipe List")
            .navigationDestination(for: Recipe.self) { recipe in
                RecipeDetailView(recipe: recipe)
            }
            .sheet(isPresented: $isShowingAddNewRecipeForm, content: {
                AddRecipeView()
            })
            .toolbar {
                Button {
                    isShowingAddNewRecipeForm.toggle()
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
