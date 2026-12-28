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
    
    var foodCategories = [String]()
    
    var photo: Data?
    
    @State private var title = String()
    @State private var selectedCategory: Categories? = nil
    @State private var steps = String()
    
    @State private var newImage: PhotosPickerItem? /// A reference to the photo selected by the user, it is later then converted to Data and then to Image.
    @State private var imageData: Data? /// Created so it can be saved in persistance.
    @State private var recipeImage: Image? /// Created so it can be viewed.
    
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
                    /// Within this section there is a PhotoPicker that is connected to a property called 'newImage' which is of type 'PhotoPickerItem'.
                    PhotosPicker(selection: $newImage) {
                        /// Checks to see if the property 'imageData' contains something.
                        /// If 'imageData' does contains something, we create a temporary UIImage property called 'uiImage'.
                        if let imageData, let uiImage = UIImage(data: imageData) {
                            /// Take whatever is within the 'uiImage' property and create a Image and then display that image.
                            Image(uiImage: uiImage)
                                .resizable()
                                .scaledToFit()
                        } else {
                            /// If there isn't any data in the 'imageData' property. Default to a system image.
                            Image(systemName: "photo.badge.plus.fill")
                                .font(.largeTitle)
                                .frame(height: 250)
                                .frame(maxWidth: .infinity)
                        }
                    }
                    .onChange(of: newImage) {
                        guard let newImage else { return }
                        Task {
                            do {
                                imageData = try await newImage.loadTransferable(type: Data.self)
                            } catch {
                                print("Failed to load image: \(error.localizedDescription)")
                            }
                        }
                    }
                }
                
                Section("Category") {
                    /// When a Picker is bound to a non-string value (like your optional Categories?), each row needs an explicit .tag(...) so the picker knows which value to assign.
                    Picker(selectedCategory?.rawValue ?? "Select Category", selection: $selectedCategory) {
                        Text("Select Category").tag(nil as Categories?)
                        ForEach(Categories.allCases) { category in
                            /// Without .tag, the picker can’t map the selected row back to a value of type Categories?, so selectedCategory won’t update.
                            Text(category.rawValue).tag(category as Categories?)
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
                            photo: imageData,
                            ingrediants: ingrediants
                        )
                        modelContext.insert(newRecipe)
                        
                        dismiss()
                    }
                    .disabled(title.isEmpty)
                }
//                
//                ToolbarItem(placement: .navigation) {
//                    EditButton()
//                }
                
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
