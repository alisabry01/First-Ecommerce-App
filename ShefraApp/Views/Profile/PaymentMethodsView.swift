//
//  PaymentMethodsView.swift
//  Shefra
//
//  Payment methods view
//

import SwiftUI

struct PaymentMethodsView: View {
    @State private var paymentMethods: [PaymentMethod] = MockDataService.shared.paymentMethods
    @State private var showAddPayment = false
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 16) {
                    ForEach(paymentMethods) { payment in
                        PaymentMethodRow(payment: payment) {
                            // TODO: Edit payment method
                        }
                    }
                }
                .padding()
            }
            .overlay(
                VStack {
                    Spacer()
                    Button(action: { showAddPayment = true }) {
                        HStack {
                            Image(systemName: "plus")
                            Text("Add Payment Method")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .foregroundColor(.white)
                        .background(Color.primary)
                        .cornerRadius(AppRadius.md)
                    }
                    .padding()
                }
            )
        }
        .navigationTitle("Payment Methods")
        .sheet(isPresented: $showAddPayment) {
            // TODO: Add payment method form
        }
    }
}

struct PaymentMethodRow: View {
    let payment: PaymentMethod
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack {
                Image(systemName: payment.icon)
                    .font(.system(size: 28))
                    .foregroundColor(.primary)
                    .frame(width: 45)
                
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
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.textTertiary)
            }
            .padding()
            .background(Color.cardBackground)
            .cornerRadius(AppRadius.md)
        }
        .buttonStyle(PlainButtonStyle())
    }
}
