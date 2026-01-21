//
//  VendorDetailView.swift
//  Shefra
//
//  Vendor detail with products
//

import SwiftUI

struct VendorDetailView: View {
    let vendor: Vendor
    @State private var selectedProduct: Product?
    
    var products: [Product] {
        MockDataService.shared.getProducts(for: vendor.id)
    }
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Vendor Header
                    VStack(spacing: 16) {
                        Image(systemName: vendor.logo)
                            .font(.system(size: 80))
                            .foregroundColor(.primary)
                            .frame(width: 120, height: 120)
                            .background(Color.primary.opacity(0.1))
                            .cornerRadius(AppRadius.xl)
                        
                        VStack(spacing: 8) {
                            Text(vendor.name)
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(.textPrimary)
                            
                            HStack(spacing: 8) {
                                Image(systemName: "star.fill")
                                    .foregroundColor(.accent)
                                Text(String(format: "%.1f", vendor.rating))
                                    .font(.system(size: 16, weight: .semibold))
                                Text("(\(vendor.reviewCount)+ reviews)")
                                    .font(.system(size: 14))
                                    .foregroundColor(.textSecondary)
                            }
                            
                            Text(vendor.description)
                                .font(.system(size: 15))
                                .foregroundColor(.textSecondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)
                        }
                        
                        // Info Cards
                        HStack(spacing: 12) {
                            InfoBadge(icon: "clock.fill", text: vendor.deliveryTime)
                            InfoBadge(icon: "car.fill", text: "$\(String(format: "%.2f", vendor.deliveryFee))")
                            InfoBadge(icon: "cart.fill", text: "$\(String(format: "%.0f", vendor.minimumOrder)) min")
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.cardBackground)
                    
                    // Products
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Products")
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(.textPrimary)
                            .padding(.horizontal)
                        
                        LazyVGrid(columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ], spacing: 16) {
                            ForEach(products) { product in
                                ProductCard(product: product) {
                                    selectedProduct = product
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.bottom, 50)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .sheet(item: $selectedProduct) { product in
            ProductDetailView(product: product)
        }
    }
}

// MARK: - Info Badge
struct InfoBadge: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 14))
            Text(text)
                .font(.system(size: 13, weight: .medium))
        }
        .foregroundColor(.primary)
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(Color.primary.opacity(0.1))
        .cornerRadius(AppRadius.full)
    }
}
