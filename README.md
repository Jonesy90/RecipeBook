# Recipe Book & Meal Planner: iOS Project


## Overview:
This is my app created from scratch. One thing I've learned about myself is that I learn by doing and not by endless YouTube or Udemy tutorials and actually writing code for myself.
So in this project, I've taken the HackingWithSwift, YouTube, documentation, books and anything else and asked Claude AI to give me a project to write myself without any code (a sort of figure-it-out task).

What Claude AI gave me was a markup file that provided me with guided project for building a iOS app using Swift, SwiftUI and SwiftData. Breaking it down into the following chapters (or phases - 7 in total):

1. Models & Setup: First task was to define the type of data the app would be using. In this case, I had three custom data models (Recipe, Ingredient and PlannedMeal).
2. Recipe List & Detail Screens: Shows a list of saved Recipes in a list, with each Recipe linking to a RecipeDetailView that displays the details of a Recipe.
3. Add Recipe Form: Create a new view (AddRecipeView) that allows the user to create a new Recipe and add it to the ModelContext (SwiftData).
4. Persistence & Editing: Handling the persistence and editing of saved Recipes (editing to be handled in RecipeDetailView).
5. Photos: Allow the user to pick a photo for a Recipe and see it throughout the app.
6. Search & Filtering: Find recipes by name and narrow them down by category.
7. Weekly Meal Planner: Assign a recipe to each day of the week and remember the plan.

## Screenshots
<img width="166" height="356" alt="Screenshot iPhone 18 Pro Max 30-12-2026 at 14 22 40" src="https://github.com/user-attachments/assets/d5d7585b-92c3-4b39-8eb0-51c98127a2db" />
<img width="166" height="356" alt="Screenshot iPhone 18 Pro Max 30-12-2026 at 14 24 06" src="https://github.com/user-attachments/assets/75b6a665-9476-468e-9a1d-fe7ad887a1fd" />
<img width="166" height="356" alt="Screenshot iPhone 18 Pro Max 30-12-2026 at 14 24 11" src="https://github.com/user-attachments/assets/05dd8053-e1ab-4059-b793-7c20a118943c" />
<img width="166" height="356" alt="Screenshot iPhone 18 Pro Max 30-12-2026 at 14 24 16" src="https://github.com/user-attachments/assets/fe561c58-3e64-4358-ba69-e920a52c72ad" />
<img width="166" height="356" alt="Screenshot iPhone 18 Pro Max 30-12-2026 at 14 24 19" src="https://github.com/user-attachments/assets/b396f64b-208c-4092-9950-82b7e7799fdf" />
<img width="166" height="356" alt="Screenshot iPhone 18 Pro Max 30-12-2026 at 14 24 22" src="https://github.com/user-attachments/assets/89609e7e-43e1-4a7d-85e1-80302eb91cc5" />
<img width="166" height="356" alt="Screenshot iPhone 18 Pro Max 30-12-2026 at 14 24 27" src="https://github.com/user-attachments/assets/d69c1ba9-60ee-49eb-9fb2-1ae702098c2b" />
<img width="166" height="356" alt="Screenshot iPhone 18 Pro Max 30-12-2026 at 14 24 33" src="https://github.com/user-attachments/assets/ca8de6b0-06dc-4333-a8e2-b9a51fc21f79" />
<img width="166" height="356" alt="Screenshot iPhone 18 Pro Max 30-12-2026 at 14 24 41" src="https://github.com/user-attachments/assets/43f8db9c-ea6d-42a3-8cfa-e65d7b640c6b" />
<img width="166" height="356" alt="Screenshot iPhone 18 Pro 30-12-2026 at 14 19 18" src="https://github.com/user-attachments/assets/c33b09a6-f607-4c69-b579-5e88535b7102" />


## What I Learned
1. SwiftData: Using SwiftData to handle persistence throughout the app. Using @Model on a model class to make it persistent.
2. @Attribute: When storing photos, I used @Attribute and saved it as a Data type to local storage.
3. @Query: Fetches all instances of the selected model (used for the following models - Recipe, Ingredient and PlannedMeal).
4. @Environment: In the app, I used it to save models (e.g., \.modelContext) and dismissing view (e.g., \.dismiss).
5. @Bindable: This was used when editing Recipes in RecipeDetailView.
6. PhotoUI, PhotoPicker & PhotoPickerItem: Learnt how to handle take photos from the user Photo library, save it as a Data (so it can be saved as part of the model). Converting Data to UIImage then Image.

## What I struggled with
- Working with @Relationships for SwiftData and persistence was a bit tricky to begin with. In this app, it was getting Recipe and PlannedMeal.
- Creating a decent UI. I feel like I'm getting a hand of SwiftUI but creating a decent looking UI is something I struggle with.

## Checklist
TBC
