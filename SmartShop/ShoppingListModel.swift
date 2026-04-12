// Name: Matthew Zygiel
// Student ID: 101487855
// Description: Core data model for the application. Manages shopping items and product groups,
// handles add/delete operations, performs tax calculations, and saves/loads data using UserDefaults.

import Foundation
import SwiftUI
import Combine

class ShoppingListModel: ObservableObject {
    
    @Published var items: [ShoppingItem] = []
    
    @Published var groups: [ProductGroup] = [
        ProductGroup(name: "Food", taxRate: 0.05),
        ProductGroup(name: "Medication", taxRate: 0.0),
        ProductGroup(name: "Cleaning", taxRate: 0.13)
    ]
    
    init() {
        loadItems()
    }
    
    func addItem(name: String, price: Double, group: String) {
        let newItem = ShoppingItem(name: name, price: price, group: group)
        items.append(newItem)
        saveItems()
    }
    
    func deleteItem(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
        saveItems()
    }
    
    // MARK: - TAX CALCULATIONS PER GROUP
    var subtotal: Double {
        items.reduce(0) { $0 + $1.price }
    }
    
    var tax: Double {
        items.reduce(0) { total, item in
            let rate = groups.first(where: { $0.name == item.group })?.taxRate ?? 0
            return total + (item.price * rate)
        }
    }
    
    var total: Double {
        subtotal + tax
    }
    
    // MARK: - GROUP TOTALS
    func totalForGroup(_ group: ProductGroup) -> Double {
        items
            .filter { $0.group == group.name }
            .reduce(0) { $0 + $1.price }
    }
    
    func taxForGroup(_ group: ProductGroup) -> Double {
        totalForGroup(group) * group.taxRate
    }
    
    // MARK: - SAVE / LOAD
    func saveItems() {
        if let encoded = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(encoded, forKey: "shoppingItems")
        }
    }
    
    func loadItems() {
        if let data = UserDefaults.standard.data(forKey: "shoppingItems"),
           let decoded = try? JSONDecoder().decode([ShoppingItem].self, from: data) {
            items = decoded
        }
    }
}
