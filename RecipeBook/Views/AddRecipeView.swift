//
//  AddRecipeView.swift
//  RecipeBook
//
//  Created by Michael Jones on 12/12/2026.
//

import SwiftUI
import SwiftData
import PhotosUI

struct AddRecipeView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var modelContext
    
    /// In Swift Collections, a "predicate" is a closure. It provides logic that determine whether an item should be included in the filtered result.
    let categoryPredicate: (Categories) -> Bool = {
        $0 != .all
    }
    
    var foodCategories = [String]()
    
    var photo: Data?
    
    @State private var title = String()
    @State private var selectedCategory: Categories = .all
    @State private var steps = String()
    @State private var recipePhotoItem: PhotosPickerItem? // A reference to the photo selected by the user, it is later then converted to Data and then to Image.
    @State private var recipeData: Data? // Created so it can be saved in persistance.
    @State private var recipeImage: Image? // Created so it can be viewed.
    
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
                
                Section("Photo") {
                    // TODO: Add a photo section to the Add Recipe form with a picker button and a preview.
                    VStack {
                        PhotosPicker("Add Photo", selection: $recipePhotoItem, matching: .images)
                        recipeImage?
                            .resizable()
                            .scaledToFit()
                            .frame(width: 200, height: 200)
                    }
                    .onChange(of: recipePhotoItem) {
                        Task {
                            /// Convert the photo selected to a Data type for persistance.
                            if let data = try? await recipePhotoItem?.loadTransferable(type: Data.self) {
                                recipeData = data
                                /// Convert the Data into a UIImage so it can be viewed on the screen.
                                if let uiImage = UIImage(data: data) {
                                    recipeImage = Image(uiImage: uiImage)
                                }
                            } else {
                                // TODO: Handle the failure in a better way.
                                print("Failed ot load image data.")
                            }
                        }
                    }
                }
                
                Section("Category") {
                    Picker("Select Category", selection: $selectedCategory) {
                        ForEach(Categories.allCases.filter(categoryPredicate), id: \.self) { category in
                            Text(category.rawValue)
                        }
                    }
                }
                
                Section("Steps") {
                    /// TODO: Add numbered bullet points to the steps TextEditor.
                    /// Every time the user presses return, a new line with the number is applied.
                    TextEditor(text: $steps)
                        .frame(minHeight: 160)
                        .frame(maxWidth: .infinity)
                }
                
                Section("Ingrediants") {
                    if !ingrediants.isEmpty {
                        ForEach(ingrediants, id: \.self) { ingrediant in
                            HStack {
                                Text(ingrediant.name)
                                Spacer()
                                Text(ingrediant.quanity.clean)
                                Text(ingrediant.unit)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .onDelete { indexSet in
                            ingrediants.remove(atOffsets: indexSet)
                        }
                        .onMove { sourceOffset, destinationOffset in
                            ingrediants.move(fromOffsets: sourceOffset, toOffset: destinationOffset)
                        }
                    } else {
                        Text("No Ingrediants Yet").foregroundStyle(.secondary)
                    }
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Add Ingredient")
                            .font(.headline)
                        
                        TextField("Name:", text: $ingrediantName)
                        HStack {
                            TextField("Quantity", value: $ingrediantQuanity, format: .number)
                                .keyboardType(.decimalPad)
                            
                            Picker("Unit", selection: $ingrediantUnit) {
                                ForEach(["g", "kg", "ml", "l", "tsp", "tbsp", "cup", "pcs"], id: \.self) { unit in
                                    Text(unit).tag(unit)
                                }
                            }
                            .pickerStyle(.menu)
                        }
                        
                        Spacer()
                        
                        Button {
                            let newIngredient = Ingrediants(name: ingrediantName, quanity: ingrediantQuanity, unit: ingrediantUnit)
                            ingrediants.append(newIngredient)
                            
                            ingrediantName = ""
                            ingrediantQuanity = 0
                            ingrediantUnit = ""
                            
                        } label: {
                            Label("Add Ingredient", systemImage: "plus.circle.fill")
                        }
                        .disabled(ingrediantName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    }
                }
            }
            .navigationTitle("Add New Recipe")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button(role: .confirm) {
                        // TODO: Store the chosen photo's data in the recipe on Save.
                        let newRecipe = Recipe(
                            title: title,
                            category: selectedCategory,
                            steps: steps,
                            createdAt: Date.now,
                            photo: recipeData,
                            ingrediants: ingrediants
                        )
                        modelContext.insert(newRecipe)
                        
                        dismiss()
                    }
                    .disabled(title.isEmpty)
                }
                
                ToolbarItem(placement: .navigation) {
                    EditButton()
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

/// Extension on Double.
/// Adds a new read-only property called 'clean' for all Double values.
/// Returns a String without any trailing ".0". Turning the number into a Integer, while leaving non-integers alone.
extension Double {
    var clean: String {
        /// truncatingRemainder computes the fractional part of the Double.
        truncatingRemainder(dividingBy: 1) == 0 ? String(format: "%.0f", self) : String(self)
    }
}

#Preview {
    AddRecipeView()
}
