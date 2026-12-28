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
    @State private var selectedCategory: Categories? = nil
    
    @Query(sort: \Recipe.createdAt, order: .forward) private var recipes: [Recipe]
    
    /// Computed property that re-evaluates whenever any of the inputs it depends on changes (e.g., searchableText, selectedCategory and Recipes).
    private var filteredRecipes: [Recipe] {
        /// 1. Normalise the search text by trimming any spaces (leading and trailing).
        let query = searchableText.trimmingCharacters(in: .whitespaces)
        
        /// 2. Filter the full list using two conditions.
        return recipes.filter { recipe in
            /// a. Search Match: Either no search text or the title contains the text in the query.
            let matchesSearch = query.isEmpty || recipe.title.localizedStandardContains(query)
            /// b. Category Match: Either no category selected or the recipe category matches selected one (selectedCategory).
            let matchesCategory = selectedCategory == nil || recipe.category == selectedCategory
            
            /// 3. Only include recipes that satisfy both conditions.
            return matchesSearch && matchesCategory
        }
    }
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(filteredRecipes, id: \.self) { recipe in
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
                            selectedCategory = nil
                        } label: {
                            Label("All Categories", systemImage: selectedCategory == nil ? "checkmark": "line.3.horizontal.decrease.circle")
                        }
                        
                        ForEach(Categories.allCases, id: \.id) { category in
                            Button {
                                selectedCategory = category
                            } label: {
                                Label(category.displayName, systemImage: selectedCategory == category ? "checkmark" : "circle")
                            }
                        }
                    } label: {
                        Label(selectedCategory?.displayName ?? "Filter", systemImage: "line.3.horizontal.decrease.circle")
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
