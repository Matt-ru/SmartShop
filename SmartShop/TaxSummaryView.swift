// Name: Matthew Zygiel
// Student Number: 101487855
// Description: Displays a breakdown of taxes by product group, including subtotal,
// tax amount per group, and overall totals for the shopping list.

import SwiftUI

struct TaxSummaryView: View {
    
    @EnvironmentObject var shoppingList: ShoppingListModel
    
    var body: some View {
        VStack {
            
            List {
                ForEach(shoppingList.groups) { group in
                    
                    let subtotal = shoppingList.totalForGroup(group)
                    let tax = shoppingList.taxForGroup(group)
                    
                    if subtotal > 0 {
                        VStack(alignment: .leading) {
                            Text(group.name).bold()
                            Text("Subtotal: $\(subtotal, specifier: "%.2f")")
                            Text("Tax: $\(tax, specifier: "%.2f")")
                        }
                    }
                }
            }
            
            VStack(spacing: 10) {
                Text("Total Tax: $\(shoppingList.tax, specifier: "%.2f")")
                Text("Final Total: $\(shoppingList.total, specifier: "%.2f")")
                    .bold()
            }
            .padding()
        }
        .navigationTitle("Tax Summary")
    }
}
