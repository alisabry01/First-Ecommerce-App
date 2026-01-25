//
//  ProductDetailView.swift
//  Shefra
//
//  Detailed product view
//

import SwiftUI

struct ProductDetailView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var cartManager: CartManager
    let product: Product
    @State private var quantity = 1
    @State private var showReviews = false
    
    var reviews: [Review] {
        MockDataService.shared.getReviews(for: product.id)
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        // Product Image
                        ZStack(alignment: .topTrailing) {
                            Text(product.images.first ?? "📦")
                                .font(.system(size: 150))
                                .frame(maxWidth: .infinity)
                                .frame(height: 300)
                                .background(Color.surfaceBackground)
                            
                            if product.hasDiscount {
                                Text("-\(product.discount!)%")
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(Color.accentRed)
                                    .cornerRadius(AppRadius.md)
                                    .padding()
                            }
                        }
                        
                        VStack(alignment: .leading, spacing: 16) {
                            // Product Info
                            VStack(alignment: .leading, spacing: 8) {
                                Text(product.name)
                                    .font(.system(size: 28, weight: .bold))
                                    .foregroundColor(.textPrimary)
                                
                                Text(product.vendorName)
                                    .font(.system(size: 16))
                                    .foregroundColor(.textSecondary)
                                
                                HStack(spacing: 8) {
                                    StarRating(rating: product.rating, size: 16)
                                    Text(String(format: "%.1f", product.rating))
                                        .font(.system(size: 16, weight: .semibold))
                                    Text("(\(product.reviewCount) reviews)")
                                        .font(.system(size: 14))
                                        .foregroundColor(.textSecondary)
                                    
                                    Spacer()
                                    
                                    Button(action: { showReviews = true }) {
                                        Text("See All")
                                            .font(.system(size: 14, weight: .medium))
                                            .foregroundColor(.primary)
                                    }
                                }
                            }
                            
                            Divider()
                            
                            // Price
                            HStack(alignment: .bottom, spacing: 8) {
                                if product.hasDiscount {
                                    Text("$\(String(format: "%.2f", product.price))")
                                        .font(.system(size: 18))
                                        .foregroundColor(.textTertiary)
                                        .strikethrough()
                                }
                                Text("$\(String(format: "%.2f", product.discountedPrice))")
                                    .font(.system(size: 32, weight: .bold))
                                    .foregroundColor(.primary)
                                
                                Text("/ \(product.unit)")
                                    .font(.system(size: 16))
                                    .foregroundColor(.textSecondary)
                                
                                Spacer()
                            }
                            
                            Divider()
                            
                            // Description
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Description")
                                    .font(.system(size: 20, weight: .semibold))
                                    .foregroundColor(.textPrimary)
                                
                                Text(product.description)
                                    .font(.system(size: 16))
                                    .foregroundColor(.textSecondary)
                                    .lineSpacing(4)
                            }
                            
                            Divider()
                            
                            // Stock Info
                            HStack {
                                Image(systemName: "cube.box.fill")
                                    .foregroundColor(product.stock > 10 ? .success : .warning)
                                Text(product.stock > 10 ? "In Stock" : "Limited Stock (\(product.stock) left)")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(product.stock > 10 ? .success : .warning)
                            }
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(
                                (product.stock > 10 ? Color.success : Color.warning).opacity(0.1)
                            )
                            .cornerRadius(AppRadius.md)
                            
                            // Recent Reviews
                            if !reviews.isEmpty {
                                VStack(alignment: .leading, spacing: 12) {
                                    Text("Recent Reviews")
                                        .font(.system(size: 20, weight: .semibold))
                                        .foregroundColor(.textPrimary)
                                    
                                    ForEach(reviews.prefix(2)) { review in
                                        ReviewCardView(review: review)
                                    }
                                }
                            }
                        }
                        .padding()
                    }
                    .padding(.bottom, 100)
                }
                
                // Bottom Add to Cart Bar
                VStack {
                    Spacer()
                    
                    HStack(spacing: 16) {
                        // Quantity Selector
                        HStack(spacing: 16) {
                            Button(action: {
                                if quantity > 1 {
                                    quantity -= 1
                                }
                            }) {
                                Image(systemName: "minus.circle.fill")
                                    .font(.system(size: 28))
                                    .foregroundColor(quantity > 1 ? .primary : .textTertiary)
                            }
                            .disabled(quantity <= 1)
                            
                            Text("\(quantity)")
                                .font(.system(size: 20, weight: .semibold))
                                .frame(minWidth: 30)
                            
                            Button(action: {
                                if quantity < product.stock {
                                    quantity += 1
                                }
                            }) {
                                Image(systemName: "plus.circle.fill")
                                    .font(.system(size: 28))
                                    .foregroundColor(quantity < product.stock ? .primary : .textTertiary)
                            }
                            .disabled(quantity >= product.stock)
                        }
                        
                        // Add to Cart Button
                        Button(action: {
                            withAnimation(.spring(response: 0.3)) {
                                let result = cartManager.addItem(product, quantity: quantity)
                                switch result {
                                case .success:
                                    dismiss()
                                case .failure(let error):
                                    print(error.localizedDescription)
                                }
                            }
                        }) {
                            HStack {
                                Image(systemName: "cart.fill")
                                Text("Add to Cart")
                                    .fontWeight(.semibold)
                            }
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .foregroundColor(.white)
                            .background(
                                LinearGradient(
                                    colors: [Color.primary, Color.primaryDark],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .cornerRadius(AppRadius.md)
                            .shadow(color: Color.primary.opacity(0.3), radius: 8, y: 4)
                        }
                        .disabled(quantity > product.stock)
                    }
                    .padding()
                    .background(
                        Color.cardBackground
                            .shadow(color: Color.black.opacity(0.1), radius: 8, y: -4)
                    )
                }
                .ignoresSafeArea(edges: .bottom)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.system(size: 28))
                            .foregroundColor(.textSecondary)
                    }
                }
            }
            .sheet(isPresented: $showReviews) {
                ReviewsView(product: product)
            }
        }
    }
}

// MARK: - Review Card
struct ReviewCardView: View {
    let review: Review
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(review.userName)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(.textPrimary)
                    
                    StarRating(rating: review.rating, size: 12)
                }
                
                Spacer()
                
                Text(review.createdAt, style: .date)
                    .font(.system(size: 12))
                    .foregroundColor(.textTertiary)
            }
            
            if !review.title.isEmpty {
                Text(review.title)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.textPrimary)
            }
            
            Text(review.comment)
                .font(.system(size: 14))
                .foregroundColor(.textSecondary)
                .lineLimit(3)
        }
        .padding()
        .background(Color.surfaceBackground)
        .cornerRadius(AppRadius.md)
    }
}
