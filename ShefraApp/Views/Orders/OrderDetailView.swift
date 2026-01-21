//
//  OrderDetailView.swift
//  Shefra
//
//  Order detail with tracking
//

import SwiftUI

struct OrderDetailView: View {
    @Environment(\.dismiss) var dismiss
    let order: Order
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        // Order Status
                        VStack(spacing: 16) {
                            Image(systemName: order.status.icon)
                                .font(.system(size: 60))
                                .foregroundColor(order.status.color)
                            
                            Text(order.status.rawValue)
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(.textPrimary)
                            
                            if order.status != .delivered && order.status != .cancelled {
                                VStack(spacing: 4) {
                                    Text("Estimated delivery")
                                        .font(.system(size: 14))
                                        .foregroundColor(.textSecondary)
                                    Text(order.estimatedDelivery, style: .time)
                                        .font(.system(size: 18, weight: .semibold))
                                        .foregroundColor(.primary)
                                }
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.cardBackground)
                        .cornerRadius(AppRadius.md)
                        
                        // Tracking Timeline
                        if !order.trackingUpdates.isEmpty {
                            VStack(alignment: .leading, spacing: 16) {
                                Text("Tracking")
                                    .font(.system(size: 20, weight: .semibold))
                                    .foregroundColor(.textPrimary)
                                
                                VStack(spacing: 0) {
                                    ForEach(Array(order.trackingUpdates.enumerated()), id: \.element.id) { index, update in
                                        TrackingStep(
                                            update: update,
                                            isLast: index == order.trackingUpdates.count - 1
                                        )
                                    }
                                }
                            }
                            .padding()
                            .background(Color.cardBackground)
                            .cornerRadius(AppRadius.md)
                        }
                        
                        // Order Info
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Order Information")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.textPrimary)
                            
                            VStack(spacing: 12) {
                                InfoRow(label: "Order Number", value: order.orderNumber)
                                InfoRow(label: "Vendor", value: order.vendor.name)
                                InfoRow(label: "Placed on", value: order.createdAt.formatted(date: .abbreviated, time: .shortened))
                                InfoRow(label: "Payment", value: order.paymentMethod.displayName)
                            }
                        }
                        .padding()
                        .background(Color.cardBackground)
                        .cornerRadius(AppRadius.md)
                        
                        // Delivery Address
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Delivery Address")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.textPrimary)
                            
                            VStack(alignment: .leading, spacing: 6) {
                                Text(order.deliveryAddress.label)
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.textPrimary)
                                
                                Text(order.deliveryAddress.fullAddress)
                                    .font(.system(size: 14))
                                    .foregroundColor(.textSecondary)
                            }
                        }
                        .padding()
                        .background(Color.cardBackground)
                        .cornerRadius(AppRadius.md)
                        
                        // Price Summary
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Payment Summary")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.textPrimary)
                            
                            VStack(spacing: 12) {
                                HStack {
                                    Text("Subtotal")
                                        .foregroundColor(.textSecondary)
                                    Spacer()
                                    Text("$\(String(format: "%.2f", order.subtotal))")
                                        .fontWeight(.medium)
                                }
                                
                                HStack {
                                    Text("Delivery Fee")
                                        .foregroundColor(.textSecondary)
                                    Spacer()
                                    Text("$\(String(format: "%.2f", order.deliveryFee))")
                                        .fontWeight(.medium)
                                }
                                
                                HStack {
                                    Text("Tax")
                                        .foregroundColor(.textSecondary)
                                    Spacer()
                                    Text("$\(String(format: "%.2f", order.tax))")
                                        .fontWeight(.medium)
                                }
                                
                                Divider()
                                
                                HStack {
                                    Text("Total")
                                        .font(.system(size: 18, weight: .bold))
                                    Spacer()
                                    Text("$\(String(format: "%.2f", order.total))")
                                        .font(.system(size: 22, weight: .bold))
                                        .foregroundColor(.primary)
                                }
                            }
                        }
                        .padding()
                        .background(Color.cardBackground)
                        .cornerRadius(AppRadius.md)
                    }
                    .padding()
                    .padding(.bottom, 50)
                }
            }
            .navigationTitle("Order Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

// MARK: - Tracking Step
struct TrackingStep: View {
    let update: TrackingUpdate
    let isLast: Bool
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            VStack(spacing: 4) {
                Circle()
                    .fill(update.status.color)
                    .frame(width: 16, height: 16)
                
                if !isLast {
                    Rectangle()
                        .fill(Color.textTertiary.opacity(0.3))
                        .frame(width: 2, height: 40)
                }
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(update.message)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.textPrimary)
                
                Text(update.timestamp, style: .time)
                    .font(.system(size: 13))
                    .foregroundColor(.textSecondary)
            }
            
            Spacer()
        }
    }
}

// MARK: - Info Row
struct InfoRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .foregroundColor(.textSecondary)
            Spacer()
            Text(value)
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(.textPrimary)
        }
    }
}
