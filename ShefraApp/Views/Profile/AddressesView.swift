//
//  AddressesView.swift
//  Shefra
//
//  Address management view
//

import SwiftUI

struct AddressesView: View {
    @State private var addresses: [Address] = [
        Address(label: "Home", street: "123 Main St", city: "San Francisco", state: "CA", zipCode: "94102", isDefault: true),
        Address(label: "Work", street: "456 Market St", city: "San Francisco", state: "CA", zipCode: "94103")
    ]
    @State private var showAddAddress = false
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 16) {
                    ForEach(addresses) { address in
                        AddressRow(address: address, isDefault: address.isDefault) {
                            // TODO: Edit address
                        }
                    }
                }
                .padding()
            }
            .overlay(
                VStack {
                    Spacer()
                    Button(action: { showAddAddress = true }) {
                        HStack {
                            Image(systemName: "plus")
                            Text("Add Address")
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
        .navigationTitle("My Addresses")
        .sheet(isPresented: $showAddAddress) {
            // TODO: Add address form
        }
    }
}

struct AddressRow: View {
    let address: Address
    let isDefault: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(address.label)
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.textPrimary)
                        
                        if isDefault {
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
