//
//  Components.swift
//  Shefra
//
//  Reusable UI components
//

import SwiftUI

// MARK: - Product Card
struct ProductCard: View {
    let product: Product
    @EnvironmentObject var cartManager: CartManager
    var onTap: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Product Image
            ZStack(alignment: .topTrailing) {
                Text(product.images.first ?? "📦")
                    .font(.system(size: 80))
                    .frame(maxWidth: .infinity)
                    .frame(height: 120)
                    .background(Color.surfaceBackground)
                    .cornerRadius(AppRadius.md)
                
                // Discount Badge
                if product.hasDiscount {
                    Text("-\(product.discount!)%")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.accentRed)
                        .cornerRadius(AppRadius.sm)
                        .padding(8)
                }
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(product.name)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.textPrimary)
                    .lineLimit(2)
                
                Text(product.vendorName)
                    .font(.system(size: 12))
                    .foregroundColor(.textSecondary)
                
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .font(.system(size: 10))
                        .foregroundColor(.accent)
                    Text(String(format: "%.1f", product.rating))
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.textSecondary)
                    Text("(\(product.reviewCount))")
                        .font(.system(size: 10))
                        .foregroundColor(.textTertiary)
                }
                
                HStack {
                    VStack(alignment: .leading, spacing: 2) {
                        if product.hasDiscount {
                            Text("$\(String(format: "%.2f", product.price))")
                                .font(.system(size: 12))
                                .foregroundColor(.textTertiary)
                                .strikethrough()
                        }
                        Text("$\(String(format: "%.2f", product.discountedPrice))")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.primary)
                    }
                    
                    Spacer()
                    
                    Button(action: {
                        withAnimation(.spring(response: 0.3)) {
                            _ = cartManager.addItem(product)
                        }
                    }) {
                        Image(systemName: cartManager.contains(product) ? "checkmark.circle.fill" : "plus.circle.fill")
                            .font(.system(size: 24))
                            .foregroundColor(.primary)
                    }
                }
            }
            .padding(.horizontal, 4)
        }
        .padding(8)
        .background(Color.cardBackground)
        .cornerRadius(AppRadius.md)
        .shadow(color: Color(red: 0, green: 0, blue: 0).opacity(0.08), radius: 8, y: 4)
        .onTapGesture(perform: onTap)
    }
}

// MARK: - Category Card
struct CategoryCard: View {
    let category: Category
    var isSelected: Bool = false
    
    var body: some View {
        VStack(spacing: 8) {
            Text(category.icon)
                .font(.system(size: 32))
            Text(category.name)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(isSelected ? .white : .textPrimary)
        }
        .frame(width: 80, height: 80)
        .background(
            isSelected
            ? LinearGradient(colors: [Color.primary, Color.primaryDark], startPoint: .topLeading, endPoint: .bottomTrailing)
            : LinearGradient(colors: [Color.surfaceBackground, Color.surfaceBackground], startPoint: .topLeading, endPoint: .bottomTrailing)
        )
        .cornerRadius(AppRadius.md)
        .shadow(color: isSelected ? Color.primary.opacity(0.3) : SwiftUI.Color.black.opacity(0.05), radius: 8, y: 4)
    }
}

// MARK: - Star Rating
struct StarRating: View {
    let rating: Double
    let maxRating: Int = 5
    let size: CGFloat
    
    var body: some View {
        HStack(spacing: 2) {
            ForEach(0..<maxRating, id: \.self) { index in
                Image(systemName: starType(for: index))
                    .font(.system(size: size))
                    .foregroundColor(.accent)
            }
        }
    }
    
    private func starType(for index: Int) -> String {
        let filledStars = Int(rating)
        let hasHalfStar = rating - Double(filledStars) >= 0.5
        
        if index < filledStars {
            return "star.fill"
        } else if index == filledStars && hasHalfStar {
            return "star.leadinghalf.filled"
        } else {
            return "star"
        }
    }
}

// MARK: - Search Bar
struct SearchBar: View {
    @Binding var text: String
    var placeholder: String = "Search products..."
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.textSecondary)
            
            TextField(placeholder, text: $text)
                .font(.system(size: AppTypography.body))
            
            if !text.isEmpty {
                Button(action: { text = "" }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.textTertiary)
                }
            }
        }
        .padding()
        .background(Color.surfaceBackground)
        .cornerRadius(AppRadius.md)
    }
}

// MARK: - Vendor Card
struct VendorCard: View {
    let vendor: Vendor
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Banner
            HStack {
                Image(systemName: vendor.logo)
                    .font(.system(size: 40))
                    .foregroundColor(.primary)
                    .frame(width: 60, height: 60)
                    .background(Color.primary.opacity(0.1))
                    .cornerRadius(AppRadius.md)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(vendor.name)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.textPrimary)
                    
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .font(.system(size: 12))
                            .foregroundColor(.accent)
                        Text(String(format: "%.1f", vendor.rating))
                            .font(.system(size: 14, weight: .medium))
                        Text("(\(vendor.reviewCount)+ reviews)")
                            .font(.system(size: 12))
                            .foregroundColor(.textSecondary)
                    }
                    
                    HStack(spacing: 8) {
                        Label(vendor.deliveryTime, systemImage: "clock")
                            .font(.system(size: 12))
                            .foregroundColor(.textSecondary)
                        
                        Circle()
                            .fill(Color.textTertiary)
                            .frame(width: 3, height: 3)
                        
                        Label("$\(String(format: "%.2f", vendor.deliveryFee))", systemImage: "car")
                            .font(.system(size: 12))
                            .foregroundColor(.textSecondary)
                    }
                }
            }
            
            Text(vendor.description)
                .font(.system(size: 14))
                .foregroundColor(.textSecondary)
                .lineLimit(2)
        }
        .padding()
        .background(Color.cardBackground)
        .cornerRadius(AppRadius.md)
        .shadow(color: Color(red: 0, green: 0, blue: 0).opacity(0.08), radius: 8, y: 4)
    }
}

// MARK: - Empty State
struct EmptyStateView: View {
    let icon: String
    let title: String
    let message: String
    var actionTitle: String?
    var action: (() -> Void)?
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 60))
                .foregroundColor(.textTertiary)
            
            VStack(spacing: 8) {
                Text(title)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.textPrimary)
                
                Text(message)
                    .font(.system(size: 15))
                    .foregroundColor(.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
            
            if let actionTitle = actionTitle, let action = action {
                Button(action: action) {
                    Text(actionTitle)
                        .primaryButton()
                }
                .padding(.horizontal, 32)
                .padding(.top, 8)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Loading View
struct LoadingView: View {
    var body: some View {
        VStack(spacing: 16) {
            ProgressView()
                .scaleEffect(1.5)
            Text("Loading...")
                .font(.system(size: 15))
                .foregroundColor(.textSecondary)
        }
    }
}

// MARK: - Order Status Badge
struct OrderStatusBadge: View {
    let status: OrderStatus
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: status.icon)
                .font(.system(size: 12))
            Text(status.rawValue)
                .font(.system(size: 13, weight: .medium))
        }
        .foregroundColor(.white)
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(status.color)
        .cornerRadius(AppRadius.full)
    }
}

