import SwiftUI

struct AddEditItemView: View {
    
    @State private var itemName = ""
    @State private var price = ""
    
    var body: some View {
        Form {
            Section(header: Text("Item Information")) {
                TextField("Item Name", text: $itemName)
                TextField("Price", text: $price)
                    .keyboardType(.decimalPad)
            }
            
            Button("Save Item") {
                
            }
        }
        .navigationTitle("Add / Edit Item")
    }
}
