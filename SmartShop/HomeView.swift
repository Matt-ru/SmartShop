// Name: Matthew Zygiel
// Student ID: 101487855

import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack(spacing: 20) {
            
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
            .buttonStyle(.bordered)
            
            NavigationLink("View Tax Summary") {
                TaxSummaryView()
            }
            .buttonStyle(.bordered)
        }
        .navigationTitle("Home")
        .padding()
    }
}
