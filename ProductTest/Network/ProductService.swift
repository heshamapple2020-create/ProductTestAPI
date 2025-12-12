
import Foundation


class ProductService {
    
    static func fetchProducts() async -> [Product] {
        let url = URL(string: "https://dummyjson.com/products")!
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let response = try JSONDecoder().decode(ProductResponse.self, from: data)
            return response.products
        } catch {
            print("Error: \(error)")
            return []
        }
    }
}
