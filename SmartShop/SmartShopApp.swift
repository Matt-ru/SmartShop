// Matthew Zygiel
// Student ID: 101487855

import SwiftUI
@main
struct SmartShopApp: App {
    
    @StateObject var shoppingList = ShoppingListModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(shoppingList)
        }
    }
}
