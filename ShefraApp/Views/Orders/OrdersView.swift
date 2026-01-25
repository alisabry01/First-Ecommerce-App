//
//  OrdersView.swift
//  Shefra
//
//  Orders history and tracking
//

import SwiftUI

struct OrdersView: View {
    @State private var selectedOrder: Order?
    @State private var orders: [Order] = []
    
    // Load persisted orders, fall back to mock data for demo
    private func loadOrders() {
        let persistedOrders = OrderStorage.shared.getAllOrders()
        orders = persistedOrders.isEmpty ? [
            Order(
                orderNumber: "ORD-12345",
                items: [],
                subtotal: 45.99,
                deliveryFee: 5.99,
                tax: 3.68,
                total: 55.66,
                status: .outForDelivery,
                deliveryAddress: Address(label: "Home", street: "123 Main St", city: "San Francisco", state: "CA", zipCode: "94102"),
                paymentMethod: PaymentMethod(type: .creditCard, last4: "4242", cardBrand: "Visa"),
                vendor: MockDataService.shared.vendors.first!,
                createdAt: Date().addingTimeInterval(-3600),
                estimatedDelivery: Date().addingTimeInterval(1800),
                trackingUpdates: [
                    TrackingUpdate(status: .pending, message: "Order received", timestamp: Date().addingTimeInterval(-3600)),
                    TrackingUpdate(status: .confirmed, message: "Order confirmed by vendor", timestamp: Date().addingTimeInterval(-3000)),
                    TrackingUpdate(status: .preparing, message: "Your order is being prepared", timestamp: Date().addingTimeInterval(-2400)),
                    TrackingUpdate(status: .outForDelivery, message: "Order is out for delivery", timestamp: Date().addingTimeInterval(-1800))
                ]
            ),
            Order(
                orderNumber: "ORD-12344",
                items: [],
                subtotal: 32.50,
                deliveryFee: 5.99,
                tax: 2.60,
                total: 41.09,
                status: .delivered,
                deliveryAddress: Address(label: "Home", street: "123 Main St", city: "San Francisco", state: "CA", zipCode: "94102"),
                paymentMethod: PaymentMethod(type: .applePay),
                vendor: MockDataService.shared.vendors[1],
                createdAt: Date().addingTimeInterval(-86400),
                estimatedDelivery: Date().addingTimeInterval(-84600),
                trackingUpdates: []
            )
        ] : persistedOrders
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                if orders.isEmpty {
                    EmptyStateView(
                        icon: "bag",
                        title: "No Orders Yet",
                        message: "Start shopping to see your orders here"
                    )
                } else {
                    ScrollView {
                        VStack(spacing: 16) {
                            ForEach(orders) { order in
                                OrderCard(order: order) {
                                    selectedOrder = order
                                }
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("My Orders")
            .sheet(item: $selectedOrder) { order in
                OrderDetailView(order: order)
            }
            .onAppear {
                loadOrders()
            }
        }
    }
}

// MARK: - Order Card
struct OrderCard: View {
    let order: Order
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Order #\(order.orderNumber)")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.textPrimary)
                        
                        Text(order.vendor.name)
                            .font(.system(size: 14))
                            .foregroundColor(.textSecondary)
                    }
                    
                    Spacer()
                    
                    OrderStatusBadge(status: order.status)
                }
                
                Divider()
                
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(order.createdAt, style: .date)
                            .font(.system(size: 13))
                            .foregroundColor(.textSecondary)
                        
                        Text(order.createdAt, style: .time)
                            .font(.system(size: 13))
                            .foregroundColor(.textTertiary)
                    }
                    
                    Spacer()
                    
                    Text("$\(String(format: "%.2f", order.total))")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.primary)
                }
            }
            .padding()
            .background(Color.cardBackground)
            .cornerRadius(AppRadius.md)
            .shadow(color: Color.black.opacity(0.05), radius: 4, y: 2)
        }
        .buttonStyle(PlainButtonStyle())
    }
}
