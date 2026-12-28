import SwiftUI


// TODO: Turn `ContentView` into a **tab bar** with Recipes and Planner tabs
struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Recipes", systemImage: "fork.knife") {
                RecipeListView()
            }
            
            Tab("Planner", systemImage: "list.clipboard") {
                PlannerView()
            }
        }
    }
}

#Preview {
    ContentView()
}

