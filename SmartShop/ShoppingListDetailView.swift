import SwiftUI

struct ShoppingListDetailView: View {
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Shopping List")
                .font(.title)
            
            List {
                Text("Milk - $4.99")
                Text("Medicine - $12.50")
                Text("Cleaning Spray - $6.00")
            }
            
            NavigationLink("Add Item") {
                AddEditItemView()
            }
            .buttonStyle(.borderedProminent)
            
        }
        .navigationTitle("Shopping List")
        .padding()
    }
}
