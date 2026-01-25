//
//  CartView.swift
//  Shefra
//
//  Shopping cart view
//

import SwiftUI

struct CartView: View {
    @EnvironmentObject var cartManager: CartManager
    @State private var showCheckout = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                if cartManager.items.isEmpty {
                    EmptyStateView(
                        icon: "cart",
                        title: "Your Cart is Empty",
                        message: "Add some delicious items to your cart"
                    )
                } else {
                    VStack(spacing: 0) {
                        ScrollView {
                            VStack(spacing: 16) {
                                ForEach(cartManager.items) { item in
                                    CartItemRow(item: item)
                                }
                            }
                            .padding()
                            .padding(.bottom, 200)
                        }
                        
                        Spacer()
                        
                        // Price Summary
                        VStack(spacing: 16) {
                            VStack(spacing: 12) {
                                HStack {
                                    Text("Subtotal")
                                        .foregroundColor(.textSecondary)
                                    Spacer()
                                    Text("$\(String(format: "%.2f", cartManager.subtotal))")
                                        .fontWeight(.medium)
                                }
                                
                                HStack {
                                    Text("Delivery Fee")
                                        .foregroundColor(.textSecondary)
                                    Spacer()
                                    Text("$\(String(format: "%.2f", cartManager.deliveryFee))")
                                        .fontWeight(.medium)
                                }
                                
                                HStack {
                                    Text("Tax")
                                        .foregroundColor(.textSecondary)
                                    Spacer()
                                    Text("$\(String(format: "%.2f", cartManager.tax))")
                                        .fontWeight(.medium)
                                }
                                
                                Divider()
                                
                                HStack {
                                    Text("Total")
                                        .font(.system(size: 20, weight: .bold))
                                        .foregroundColor(.textPrimary)
                                    Spacer()
                                    Text("$\(String(format: "%.2f", cartManager.total))")
                                        .font(.system(size: 24, weight: .bold))
                                        .foregroundColor(.primary)
                                }
                            }
                            .padding()
                            .background(Color.surfaceBackground)
                            .cornerRadius(AppRadius.md)
                            
                            Button(action: {
                                showCheckout = true
                            }) {
                                Text("Proceed to Checkout")
                                    .primaryButton()
                            }
                        }
                        .padding()
                        .background(
                            Color.cardBackground
                                .shadow(color: Color.black.opacity(0.1), radius: 8, y: -4)
                        )
                    }
                }
            }
            .navigationTitle("Cart (\(cartManager.itemCount))")
            .toolbar {
                if !cartManager.items.isEmpty {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(action: {
                            withAnimation {
                                cartManager.clearCart()
                            }
                        }) {
                            Text("Clear")
                                .foregroundColor(.error)
                        }
                    }
                }
            }
            .sheet(isPresented: $showCheckout) {
                CheckoutView()
            }
        }
    }
}

// MARK: - Cart Item Row
struct CartItemRow: View {
    @EnvironmentObject var cartManager: CartManager
    let item: CartItem
    
    var body: some View {
        HStack(spacing: 12) {
            // Product Image
            Text(item.product.images.first ?? "📦")
                .font(.system(size: 50))
                .frame(width: 80, height: 80)
                .background(Color.surfaceBackground)
                .cornerRadius(AppRadius.md)
            
            // Product Info
            VStack(alignment: .leading, spacing: 6) {
                Text(item.product.name)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.textPrimary)
                    .lineLimit(2)
                
                Text("$\(String(format: "%.2f", item.product.discountedPrice)) / \(item.product.unit)")
                    .font(.system(size: 14))
                    .foregroundColor(.textSecondary)
                
                // Quantity Controls
                HStack(spacing: 12) {
                    Button(action: {
                        withAnimation {
                            _ = cartManager.updateQuantity(for: item, quantity: item.quantity - 1)
                        }
                    }) {
                        Image(systemName: "minus.circle.fill")
                            .font(.system(size: 24))
                            .foregroundColor(.primary)
                    }
                    
                    Text("\(item.quantity)")
                        .font(.system(size: 16, weight: .semibold))
                        .frame(minWidth: 25)
                    
                    Button(action: {
                        withAnimation {
                            let result = cartManager.updateQuantity(for: item, quantity: item.quantity + 1)
                            if case .failure(let error) = result {
                                print(error.localizedDescription)
                            }
                        }
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.system(size: 24))
                            .foregroundColor(.primary)
                    }
                    .disabled(item.quantity >= item.product.stock)
                    
                    Spacer()
                    
                    Text("$\(String(format: "%.2f", item.totalPrice))")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.primary)
                }
            }
            
            // Remove Button
            Button(action: {
                withAnimation {
                    cartManager.removeItem(item)
                }
            }) {
                Image(systemName: "trash.fill")
                    .foregroundColor(.error)
            }
        }
        .padding()
        .background(Color.cardBackground)
        .cornerRadius(AppRadius.md)
        .shadow(color: Color.black.opacity(0.05), radius: 4, y: 2)
    }
}
