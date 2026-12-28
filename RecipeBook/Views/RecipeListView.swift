//
//  RecipeListView.swift
//  RecipeBook
//
//  Created by Michael Jones on 09/12/2026.
//

import SwiftUI
import SwiftData

struct RecipeThumbnailImageView: View {
    /// Build the thumbnail as a **reusable view** you can use in more than one place
    let photo: Data?
    
    var body: some View {
        /// It unwraps the optional data first, then tries to build an image from it. If either step fails, you get the placeholder.
        if let photo, let uiImage = UIImage(data: photo) {
            Image(uiImage: uiImage)
                .resizable()
                .scaledToFit()
                .frame(width: 104, height: 70)
                .clipShape(.capsule)
        } else {
            Image(systemName: "fork.knife")
                .resizable()
                .scaledToFit()
                .frame(width: 104, height: 70)
                .clipShape(.capsule)
        }
    }
}

struct RecipeListView: View {
    // TODO: Add a category filter (including an "All" option)
    // TODO: Move your category list into **one shared place**, since it's now used in two places
    
    @Environment(\.modelContext) var modelContext
    
    @State private var isShowingAddNewRecipeForm = false
    @State private var searchableText = ""
    @State private var filteredCategory: Categories? = nil
    
    @Query(sort: \Recipe.createdAt, order: .forward) private var recipes: [Recipe]
    
    var body: some View {
        NavigationStack {
            List {
                /// Filter applied to the recipes dataset.
                /// Is applied when searchableText is empty or contains whats in the searchableText property.
                ForEach(recipes.filter { recipe in
                    searchableText.isEmpty || recipe.title.localizedStandardContains(searchableText) && recipe.category == filteredCategory
                }) { recipe in
                    NavigationLink(value: recipe) {
                        HStack {
                            RecipeThumbnailImageView(photo: recipe.photo)
                            Text(recipe.title)
                                .font(.headline)
                        }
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
            .sheet(isPresented: $isShowingAddNewRecipeForm, content: { AddRecipeView() })
            .toolbar(content: {
                ToolbarItem(placement: .topBarLeading) {
                    Menu {
                        Button {
                            
                        } label: {
                            Label("All Categories", systemImage: filteredCategory == nil ? "checkmark": "line.3.horizontal.decrease.circle")
                        }
                        
                        ForEach(Categories.allCases, id: \.id) { category in
                            Button {
                                filteredCategory = category
                            } label: {
                                Label(category.displayName, systemImage: filteredCategory == nil ? "checkmark" : "circle")
                            }
                        }
                    } label: {
                        Label(filteredCategory?.displayName ?? "Filter", systemImage: "line.3.horizontal.decrease.circle")
                    }
                    .menuActionDismissBehavior(.automatic)
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isShowingAddNewRecipeForm.toggle()
                    } label: {
                        Label("Add Recipe", systemImage: "plus")
                    }
                }
            })
            .searchable(text: $searchableText, prompt: "Search Recipes....")
        }
    }
}

#Preview {
    RecipeListView()
}
