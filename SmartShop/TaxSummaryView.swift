import SwiftUI

struct TaxSummaryView: View {
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Tax Summary")
                .font(.title)
                
            Text("Subtotal: $23.49")
            Text("Tax: $2.35")
            Text("Total: $25.84")
                .bold()
            
        }
        .navigationTitle("Tax Summary")
        .padding()
    }
}
