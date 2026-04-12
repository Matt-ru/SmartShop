// Name: Matthew Zygiel
// Student ID: 101487855
// Description: Displays all shopping items in a list. Allows users to view, delete,
// and navigate to edit items. Also shows subtotal, tax, and total calculations.

import SwiftUI

struct ShoppingListDetailView: View {
    
    @EnvironmentObject var shoppingList: ShoppingListModel
    
    var body: some View {
        VStack {
            
            List {
                
                Section(header: Text("Items")) {
                    
                    ForEach(shoppingList.items) { item in
                        NavigationLink {
                            AddEditItemView(existingItem: item)
                        } label: {
                            Text("\(item.name) - $\(item.price, specifier: "%.2f") [\(item.group)]")
                        }
                    }
                    .onDelete(perform: shoppingList.deleteItem)
                }
                
                Section(header: Text("Totals")) {
                    Text("Subtotal: $\(shoppingList.subtotal, specifier: "%.2f")")
                    Text("Tax: $\(shoppingList.tax, specifier: "%.2f")")
                    Text("Total: $\(shoppingList.total, specifier: "%.2f")")
                        .bold()
                }
            }
            
            NavigationLink("Add Item") {
                AddEditItemView(existingItem: nil)
            }
            .buttonStyle(.borderedProminent)
            .padding()
        }
        .navigationTitle("Shopping List")
        .toolbar {
            EditButton()
        }
    }
}
