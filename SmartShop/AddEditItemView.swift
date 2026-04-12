// Name: Matthew Zygiel
// Student ID: 101487855
// Description: Form screen used to add a new item or edit an existing item.
// Handles user input for name, price, and product group, and saves data to the model.

import SwiftUI

struct AddEditItemView: View {
    
    @EnvironmentObject var shoppingList: ShoppingListModel
    @Environment(\.dismiss) var dismiss
    
    var existingItem: ShoppingItem?
    
    @State private var itemName = ""
    @State private var price = ""
    @State private var selectedGroup = "Food"
    
    var body: some View {
        Form {
            
            Section(header: Text("Item Info")) {
                TextField("Name", text: $itemName)
                TextField("Price", text: $price)
                    .keyboardType(.numbersAndPunctuation)
                
                Picker("Group", selection: $selectedGroup) {
                    ForEach(shoppingList.groups) { group in
                        Text(group.name).tag(group.name)
                    }
                }
            }
            
            Button("Save Item") {
                if let priceValue = Double(price), !itemName.isEmpty {
                    
                    if let existingItem = existingItem {
                        if let index = shoppingList.items.firstIndex(where: { $0.id == existingItem.id }) {
                            shoppingList.items[index].name = itemName
                            shoppingList.items[index].price = priceValue
                            shoppingList.items[index].group = selectedGroup
                        }
                    } else {
                        shoppingList.addItem(name: itemName, price: priceValue, group: selectedGroup)
                    }
                    
                    shoppingList.saveItems()
                    dismiss()
                }
            }
        }
        .navigationTitle(existingItem == nil ? "Add Item" : "Edit Item")
        .onAppear {
            if let item = existingItem {
                itemName = item.name
                price = String(item.price)
                selectedGroup = item.group
            }
        }
    }
}
