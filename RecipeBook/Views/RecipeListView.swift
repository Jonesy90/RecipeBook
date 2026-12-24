//
//  RecipeListView.swift
//  RecipeBook
//
//  Created by Michael Jones on 09/12/2026.
//

import SwiftUI
import SwiftData

struct RecipeThumbnailImageView: View {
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
    @Environment(\.modelContext) var modelContext
    
    @Query(sort: \Recipe.createdAt, order: .forward) private var recipes: [Recipe]
    
    @State var isShowingAddNewRecipeForm = false
    
    var body: some View {
        NavigationStack {
            // TODO: Build the thumbnail as a **reusable view** you can use in more than one place
            List {
                ForEach(recipes) { recipe in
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
