// Name: Matthew Zygiel
// Student ID: 101487855
// Description: Main home screen of the app. Provides navigation to the shopping list,
// product groups, and tax summary screens using NavigationStack and NavigationLinks.

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            
            VStack(spacing: 30) {
                
                Text("SmartShop")
                    .font(.largeTitle)
                    .bold()
                
                NavigationLink("Open Shopping List") {
                    ShoppingListDetailView()
                }
                .buttonStyle(.borderedProminent)
                
                NavigationLink("Manage Product Groups") {
                    GroupsView()
                }
                .buttonStyle(.borderedProminent)
                
                NavigationLink("View Tax Summary") {
                    TaxSummaryView()
                }
                .buttonStyle(.borderedProminent)
            }
            .navigationTitle("Home")
        }
    }
}
