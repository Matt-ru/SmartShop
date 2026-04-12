// Name: Matthew Zygiel
// Student ID: 101487855
// Description: Displays all product groups and their tax rates in a list format.
// Allows users to view available categories used for organizing shopping items.

import SwiftUI

struct GroupsView: View {
    
    @EnvironmentObject var shoppingList: ShoppingListModel
    
    var body: some View {
        VStack {
            
            List {
                ForEach(shoppingList.groups) { group in
                    Text("\(group.name) - \(Int(group.taxRate * 100))% Tax")
                }
            }
            
            Text("Custom groups can be added in future versions")
                .font(.footnote)
                .padding()
        }
        .navigationTitle("Product Groups")
    }
}
