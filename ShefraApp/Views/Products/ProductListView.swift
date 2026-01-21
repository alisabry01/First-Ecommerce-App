//
//  ProductListView.swift
//  Shefra
//
//  Product listing view
//

import SwiftUI

struct ProductListView: View {
    let category: String?
    @State private var selectedProduct: Product?
    @State private var showGrid = true
    
    var products: [Product] {
        if let category = category {
            return MockDataService.shared.getProducts(for: category)
        }
        return MockDataService.shared.products
    }
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            ScrollView {
                LazyVGrid(columns: showGrid ? [
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ] : [GridItem(.flexible())], spacing: 16) {
                    ForEach(products) { product in
                        ProductCard(product: product) {
                            selectedProduct = product
                        }
                    }
                }
                .padding()
            }
        }
        .navigationTitle(category ?? "All Products")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { showGrid.toggle() }) {
                    Image(systemName: showGrid ? "list.bullet" : "square.grid.2x2")
                        .foregroundColor(.primary)
                }
            }
        }
        .sheet(item: $selectedProduct) { product in
            ProductDetailView(product: product)
        }
    }
}
