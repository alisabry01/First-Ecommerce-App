//
//  SearchView.swift
//  Shefra
//
//  Search functionality
//

import SwiftUI

struct SearchView: View {
    @Environment(\.dismiss) var dismiss
    @State private var searchText = ""
    @State private var selectedProduct: Product?
    
    var searchResults: [Product] {
        MockDataService.shared.searchProducts(query: searchText)
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Search Bar
                    SearchBar(text: $searchText)
                        .padding()
                    
                    if searchText.isEmpty {
                        EmptyStateView(
                            icon: "magnifyingglass",
                            title: "Start Searching",
                            message: "Search for your favorite products"
                        )
                    } else if searchResults.isEmpty {
                        EmptyStateView(
                            icon: "exclamationmark.triangle",
                            title: "No Results",
                            message: "We couldn't find any products matching '\(searchText)'"
                        )
                    } else {
                        ScrollView {
                            LazyVGrid(columns: [
                                GridItem(.flexible()),
                                GridItem(.flexible())
                            ], spacing: 16) {
                                ForEach(searchResults) { product in
                                    ProductCard(product: product) {
                                        selectedProduct = product
                                    }
                                }
                            }
                            .padding()
                        }
                    }
                }
            }
            .navigationTitle("Search")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
            .sheet(item: $selectedProduct) { product in
                ProductDetailView(product: product)
            }
        }
    }
}
