// Name:: Matthew Zygiel
// Student ID: 101487855
// Description: Data structure representing a single shopping item, including name,
// price, and associated product group. Conforms to Identifiable and Codable.

import Foundation

struct ShoppingItem: Identifiable, Codable {
    var id = UUID()
    var name: String
    var price: Double
    var group: String
}
