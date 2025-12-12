
import Foundation

struct Product: Codable, Identifiable {
    let id: Int
    let title: String
    let description: String
    let price: Double
    let thumbnail: String
    
    var image: String { thumbnail }
}

struct ProductResponse: Codable {
    let products: [Product]
}
