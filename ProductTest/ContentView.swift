//
//  ContentView.swift
//  ProductTest
//
//  Created by Mahmoud Emad on 12/12/2025.
//

import SwiftUI

struct ContentView: View {
    
    @State private var products: [Product] = []
    
    var body: some View {
        NavigationView {
            List(products) { p in
                HStack(alignment: .top, spacing: 15) {
                    AsyncImage(url: URL(string: p.image)) { image in
                        image
                            .resizable()
                            .scaledToFit()
                            .frame(width: 80, height: 80)
                            .cornerRadius(8)
                        
                    } placeholder: {
                        ProgressView()
                            .frame(width: 80, height: 80)
                    }
                    
                    VStack(alignment: .leading, spacing: 6) {
                        Text(p.title)
                            .font(.headline)
                            .lineLimit(2)
                        Text(p.description)
                            .font(.caption)
                            .lineLimit(2)
                            .foregroundStyle(.gray)
                        Text("$\(p.price, specifier: "%.2f")")
                            .foregroundStyle(.green)
                    }
                }
            }
            .navigationTitle("ProductStore")
            .task {
                products = await ProductService.fetchProducts()
            }
        }
    }
}

#Preview {
    ContentView()
}
