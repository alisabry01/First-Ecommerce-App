//
//  HomeView.swift
//  Shefra
//
//  Main home screen
//

import SwiftUI

struct HomeView: View {
    @State private var searchText = ""
    @State private var selectedCategory: Category?
    @State private var showSearch = false
    @State private var selectedProduct: Product?
    
    let categories = MockDataService.shared.categories
    let vendors = MockDataService.shared.vendors
    let featuredProducts = MockDataService.shared.getFeaturedProducts()
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Header
                        VStack(spacing: 16) {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text("Good Day! 👋")
                                        .font(.system(size: 15))
                                        .foregroundColor(.textSecondary)
                                    
                                    Text("Shefra Market")
                                        .font(.system(size: 28, weight: .bold))
                                        .foregroundColor(.textPrimary)
                                }
                                
                                Spacer()
                                
                                NavigationLink(destination: ProfileView()) {
                                    Image(systemName: "person.circle.fill")
                                        .font(.system(size: 40))
                                        .foregroundColor(.primary)
                                }
                            }
                            .padding(.horizontal)
                            
                            // Search Bar
                            Button(action: { showSearch = true }) {
                                HStack {
                                    Image(systemName: "magnifyingglass")
                                        .foregroundColor(.textSecondary)
                                    
                                    Text("Search products...")
                                        .font(.system(size: AppTypography.body))
                                        .foregroundColor(.textTertiary)
                                    
                                    Spacer()
                                }
                                .padding()
                                .background(Color.surfaceBackground)
                                .cornerRadius(AppRadius.md)
                            }
                            .padding(.horizontal)
                        }
                        .padding(.top)
                        
                        // Categories
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Categories")
                                .font(.system(size: 22, weight: .bold))
                                .foregroundColor(.textPrimary)
                                .padding(.horizontal)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 12) {
                                    ForEach(categories) { category in
                                        NavigationLink(destination: ProductListView(category: category.name)) {
                                            CategoryCard(category: category)
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                        
                        // Featured Products
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Text("Featured Deals")
                                    .font(.system(size: 22, weight: .bold))
                                    .foregroundColor(.textPrimary)
                                
                                Spacer()
                                
                                NavigationLink(destination: ProductListView(category: nil)) {
                                    Text("See All")
                                        .font(.system(size: 15, weight: .medium))
                                        .foregroundColor(.primary)
                                }
                            }
                            .padding(.horizontal)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 16) {
                                    ForEach(featuredProducts) { product in
                                        ProductCard(product: product) {
                                            selectedProduct = product
                                        }
                                        .frame(width: 160)
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                        
                        // Popular Vendors
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Text("Popular Stores")
                                    .font(.system(size: 22, weight: .bold))
                                    .foregroundColor(.textPrimary)
                                
                                Spacer()
                                
                                NavigationLink(destination: VendorListView()) {
                                    Text("See All")
                                        .font(.system(size: 15, weight: .medium))
                                        .foregroundColor(.primary)
                                }
                            }
                            .padding(.horizontal)
                            
                            VStack(spacing: 12) {
                                ForEach(vendors.prefix(3)) { vendor in
                                    NavigationLink(destination: VendorDetailView(vendor: vendor)) {
                                        VendorCard(vendor: vendor)
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                }
                            }
                            .padding(.horizontal)
                        }
                        
                        Spacer(minLength: 100)
                    }
                    .padding(.bottom, 80)
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showSearch) {
                SearchView()
            }
            .sheet(item: $selectedProduct) { product in
                ProductDetailView(product: product)
            }
        }
    }
}
