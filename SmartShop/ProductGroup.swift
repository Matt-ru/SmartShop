// Name: Matthew Zygiel
// Student ID: 101487855
// Description: Data structure representing a product group with a name and tax rate.
// Used to categorize items and calculate group-based taxes.

import Foundation

struct ProductGroup: Identifiable, Codable {
    var id = UUID()
    var name: String
    var taxRate: Double
}
