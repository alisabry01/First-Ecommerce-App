//
//  CheckoutView.swift
//  Shefra
//
//  Checkout flow
//

import SwiftUI

struct CheckoutView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var cartManager: CartManager
    @EnvironmentObject var authManager: AuthManager
    @State private var selectedAddress: Address?
    @State private var selectedPayment: PaymentMethod?
    @State private var showOrderConfirmation = false
    @State private var placedOrder: Order?
    
    let addresses = [
        Address(label: "Home", street: "123 Main St", city: "San Francisco", state: "CA", zipCode: "94102", isDefault: true),
        Address(label: "Work", street: "456 Market St", city: "San Francisco", state: "CA", zipCode: "94103")
    ]
    
    let paymentMethods = MockDataService.shared.paymentMethods
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Delivery Address
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Delivery Address")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.textPrimary)
                            
                            ForEach(addresses) { address in
                                AddressCard(address: address, isSelected: selectedAddress?.id == address.id) {
                                    selectedAddress = address
                                }
                            }
                        }
                        
                        // Payment Method
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Payment Method")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.textPrimary)
                            
                            ForEach(paymentMethods) { payment in
                                PaymentCard(payment: payment, isSelected: selectedPayment?.id == payment.id) {
                                    selectedPayment = payment
                                }
                            }
                        }
                        
                        // Order Summary
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Order Summary")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.textPrimary)
                            
                            VStack(spacing: 12) {
                                ForEach(cartManager.items) { item in
                                    HStack {
                                        Text("\(item.quantity)x")
                                            .font(.system(size: 14, weight: .medium))
                                            .foregroundColor(.textSecondary)
                                        Text(item.product.name)
                                            .font(.system(size: 14))
                                            .foregroundColor(.textPrimary)
                                        Spacer()
                                        Text("$\(String(format: "%.2f", item.totalPrice))")
                                            .font(.system(size: 14, weight: .semibold))
                                    }
                                }
                                
                                Divider()
                                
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
                                        .font(.system(size: 18, weight: .bold))
                                    Spacer()
                                    Text("$\(String(format: "%.2f", cartManager.total))")
                                        .font(.system(size: 22, weight: .bold))
                                        .foregroundColor(.primary)
                                }
                            }
                            .padding()
                            .background(Color.surfaceBackground)
                            .cornerRadius(AppRadius.md)
                        }
                        
                        // Place Order Button
                        Button(action: placeOrder) {
                            Text("Place Order")
                                .primaryButton()
                        }
                        .disabled(selectedAddress == nil || selectedPayment == nil)
                        .opacity((selectedAddress == nil || selectedPayment == nil) ? 0.5 : 1.0)
                    }
                    .padding()
                    .padding(.bottom, 50)
                }
            }
            .navigationTitle("Checkout")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .sheet(isPresented: $showOrderConfirmation) {
                if let order = placedOrder {
                    OrderConfirmationView(order: order)
                }
            }
        }
    }
    
    private func placeOrder() {
        guard let address = selectedAddress,
              let payment = selectedPayment else { return }
        
        // Create order
        let order = Order(
            orderNumber: "ORD-\(Int.random(in: 10000...99999))",
            items: cartManager.items,
            subtotal: cartManager.subtotal,
            deliveryFee: cartManager.deliveryFee,
            tax: cartManager.tax,
            total: cartManager.total,
            status: .pending,
            deliveryAddress: address,
            paymentMethod: payment,
            vendor: MockDataService.shared.vendors.first!,
            estimatedDelivery: Date().addingTimeInterval(1800), // 30 minutes
            trackingUpdates: [
                TrackingUpdate(status: .pending, message: "Order received")
            ]
        )
        
        // Save order to storage
        OrderStorage.shared.saveOrder(order)
        
        placedOrder = order
        showOrderConfirmation = true
        cartManager.clearCart()
    }
}

// MARK: - Address Card
struct AddressCard: View {
    let address: Address
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(address.label)
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.textPrimary)
                        
                        if address.isDefault {
                            Text("DEFAULT")
                                .font(.system(size: 10, weight: .bold))
                                .foregroundColor(.white)
                                .padding(.horizontal, 6)
                                .padding(.vertical, 2)
                                .background(Color.primary)
                                .cornerRadius(4)
                        }
                    }
                    
                    Text(address.fullAddress)
                        .font(.system(size: 14))
                        .foregroundColor(.textSecondary)
                        .lineLimit(2)
                }
                
                Spacer()
                
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 24))
                    .foregroundColor(isSelected ? .primary : .textTertiary)
            }
            .padding()
            .background(Color.cardBackground)
            .cornerRadius(AppRadius.md)
            .overlay(
                RoundedRectangle(cornerRadius: AppRadius.md)
                    .stroke(isSelected ? Color.primary : Color.clear, lineWidth: 2)
            )
            .shadow(color: Color.black.opacity(0.05), radius: 4, y: 2)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Payment Card
struct PaymentCard: View {
    let payment: PaymentMethod
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack {
                Image(systemName: payment.icon)
                    .font(.system(size: 24))
                    .foregroundColor(.primary)
                    .frame(width: 40)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(payment.displayName)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.textPrimary)
                    
                    if payment.isDefault {
                        Text("Default")
                            .font(.system(size: 12))
                            .foregroundColor(.textSecondary)
                    }
                }
                
                Spacer()
                
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 24))
                    .foregroundColor(isSelected ? .primary : .textTertiary)
            }
            .padding()
            .background(Color.cardBackground)
            .cornerRadius(AppRadius.md)
            .overlay(
                RoundedRectangle(cornerRadius: AppRadius.md)
                    .stroke(isSelected ? Color.primary : Color.clear, lineWidth: 2)
            )
            .shadow(color: Color.black.opacity(0.05), radius: 4, y: 2)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Order Confirmation
struct OrderConfirmationView: View {
    @Environment(\.dismiss) var dismiss
    let order: Order
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                VStack(spacing: 24) {
                    Spacer()
                    
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 100))
                        .foregroundColor(.success)
                    
                    VStack(spacing: 12) {
                        Text("Order Placed!")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.textPrimary)
                        
                        Text("Your order #\(order.orderNumber) has been placed successfully")
                            .font(.system(size: 16))
                            .foregroundColor(.textSecondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 32)
                    }
                    
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Order Total")
                                .foregroundColor(.textSecondary)
                            Spacer()
                            Text("$\(String(format: "%.2f", order.total))")
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.primary)
                        }
                        
                        HStack {
                            Text("Estimated Delivery")
                                .foregroundColor(.textSecondary)
                            Spacer()
                            Text(order.estimatedDelivery, style: .time)
                                .font(.system(size: 16, weight: .medium))
                        }
                    }
                    .padding()
                    .background(Color.surfaceBackground)
                    .cornerRadius(AppRadius.md)
                    .padding(.horizontal, 24)
                    
                    Spacer()
                    
                    Button(action: {
                        dismiss()
                    }) {
                        Text("Continue Shopping")
                            .primaryButton()
                    }
                    .padding(.horizontal, 24)
                }
                .padding()
            }
            .navigationBarTitleDisplayMode(.inline)
            .interactiveDismissDisabled()
        }
    }
}
