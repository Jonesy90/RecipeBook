//
//  RecipeDetailView.swift
//  RecipeBook
//
//  Created by Michael Jones on 09/12/2026.
//

// TODO: An optional challenge: once that works, you could add an Edit button that switches between reading and editing, using a Boolean @State. That stops accidental changes while someone is cooking. Editing ingredients can come later, as they're a relationship and take a bit more thought.

import SwiftUI
import SwiftData

struct RecipeDetailView: View {
    @Bindable var recipe: Recipe
    
    var body: some View {
        List {
            Section("Category") {
                if let categoryName = recipe.category?.rawValue {
                    Text(categoryName)
                }
//                Picker(recipe.category.rawValue, selection: $recipe.category) {
//                    ForEach(Categories.allCases, id: \.self) { category in
//                        Text(category.rawValue)
//                    }
//                }
            }
            
            /// 1. Unwarps the Data? into photoData.
            /// 2. Converts the Data into UImage.
            /// 3. Converts UIImage into Image and displays the image.
            VStack(alignment: .center) {
                if let photoData = recipe.photo, let uiImage = UIImage(data: photoData) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height: 300)
                } else {
                    Image(systemName: "fork.knife")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height: 300)
                }
            }
            .padding()
            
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
