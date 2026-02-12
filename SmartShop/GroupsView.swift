import SwiftUI

struct GroupsView: View {
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Product Groups")
                .font(.title)
            
            List {
                Text("Food - 5% Tax")
                Text("Medication - 0% Tax")
                Text("Cleaning Products - 13% Tax")
            }
            
            Button("Add New Groups") {
                
            }
            .buttonStyle(.borderedProminent)
            
        }
        .navigationTitle("groups")
        .padding()
    }
}
