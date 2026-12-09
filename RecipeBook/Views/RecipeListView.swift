//
//  RecipeListView.swift
//  RecipeBook
//
//  Created by Michael Jones on 09/12/2026.
//

import SwiftUI
import SwiftData

@Query(sort: \Recipe.createdAt, order: .forward) private var recipes: [Recipe]

struct RecipeListView: View {
    var body: some View {
        NavigationStack {
            List {
                ForEach(recipes) { recipe in
                    Text(recipe.title)
                }
            }
        }
    }
}

#Preview {
    RecipeListView()
}
