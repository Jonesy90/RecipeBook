# Recipe Book & Meal Planner: iOS Project


## Overview:
This is my app created from scratch. One thing I've learned about myself is that I learn by doing and not by endless YouTube or Udemy tutorials and actually writing code for myself.
So in this project, I've taken the HackingWithSwift, YouTube, documentation, books and anything else and asked Claude AI to give me a project to write myself without any code (a sort of figure-it-out task).

What Claude AI gave me was a markup file that provided me with guided project for building a iOS app using Swift, SwiftUI and SwiftData. Breaking it down into the following chapters (or phases - 9 in total):

1. Models & Setup: First task was to define the type of data the app would be using. In this case, I had three custom data models (Recipe, Ingredient and PlannedMeal).
2. Recipe List & Detail Screens: Shows a list of saved Recipes in a list, with each Recipe linking to a RecipeDetailView that displays the details of a Recipe.
3. Add Recipe Form: Create a new view (AddRecipeView) that allows the user to create a new Recipe and add it to the ModelContext (SwiftData).
4. Persistence & Editing: Handling the persistence and editing of saved Recipes (editing to be handled in RecipeDetailView).
5. Photos: Allow the user to pick a photo for a Recipe and see it throughout the app.
6. Search & Filtering: Find recipes by name and narrow them down by category.
7. Weekly Meal Planner: Assign a recipe to each day of the week and remember the plan.
8. Shopping List: Show one combined checklist of everything needed for the week, with duplicates merged.

## Screenshots
TBC

## What I Learned
1. SwiftData: Using SwiftData to handle persistence throughout the app. Using @Model on a model class to make it persistent.
2. @Attribute: When storing photos, I used @Attribute and saved it as a Data type to local storage.
3. @Query: Fetches all instances of the selected model (used for the following models - Recipe, Ingredient and PlannedMeal).
4. @Environment: In the app, I used it to save models (e.g., \.modelContext) and dismissing view (e.g., \.dismiss).
5. @Bindable: This was used when editing Recipes in RecipeDetailView.
6. PhotoUI, PhotoPicker & PhotoPickerItem: Learnt how to handle take photos from the user Photo library, save it as a Data (so it can be saved as part of the model). Converting Data to UIImage then Image.

## What I struggled with
TBC

## Checklist
TBC
