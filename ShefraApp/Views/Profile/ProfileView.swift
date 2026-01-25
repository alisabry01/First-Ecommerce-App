//
//  ProfileView.swift
//  Shefra
//
//  User profile view
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var authManager: AuthManager
    @State private var showEditProfile = false
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    // Profile Header
                    VStack(spacing: 16) {
                        Image(systemName: "person.circle.fill")
                            .font(.system(size: 80))
                            .foregroundColor(.primary)
                        
                        if let user = authManager.currentUser {
                            VStack(spacing: 8) {
                                Text(user.name)
                                    .font(.system(size: 24, weight: .bold))
                                    .foregroundColor(.textPrimary)
                                
                                Text(user.email)
                                    .font(.system(size: 15))
                                    .foregroundColor(.textSecondary)
                                
                                Text(user.phone)
                                    .font(.system(size: 15))
                                    .foregroundColor(.textSecondary)
                            }
                            
                            Button(action: { showEditProfile = true }) {
                                Text("Edit Profile")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.primary)
                                    .padding(.horizontal, 24)
                                    .padding(.vertical, 10)
                                    .background(Color.primary.opacity(0.1))
                                    .cornerRadius(AppRadius.full)
                            }
                        }
                    }
                    .padding()
                    .background(Color.cardBackground)
                    .cornerRadius(AppRadius.md)
                    
                    // Menu Items
                    VStack(spacing: 0) {
                        NavigationLink(destination: OrdersView()) {
                            ProfileMenuItem(icon: "bag.fill", title: "My Orders", color: .primary)
                        }
                        
                        Divider().padding(.leading, 60)
                        
                        NavigationLink(destination: VendorDashboardView()) {
                            ProfileMenuItem(icon: "storefront.fill", title: "Vendor Dashboard", color: .secondary)
                        }
                        
                        Divider().padding(.leading, 60)
                        
                        NavigationLink(destination: FavoritesView()) {
                            ProfileMenuItem(icon: "heart.fill", title: "Favorites", color: .accentRed)
                        }
                        
                        Divider().padding(.leading, 60)
                        
                        NavigationLink(destination: AddressesView()) {
                            ProfileMenuItem(icon: "location.fill", title: "Addresses", color: .info)
                        }
                        
                        Divider().padding(.leading, 60)
                        
                        NavigationLink(destination: PaymentMethodsView()) {
                            ProfileMenuItem(icon: "creditcard.fill", title: "Payment Methods", color: .accent)
                        }
                        
                        Divider().padding(.leading, 60)
                        
                        ProfileMenuItem(icon: "bell.fill", title: "Notifications", color: .warning)
                        
                        Divider().padding(.leading, 60)
                        
                        NavigationLink(destination: SettingsView()) {
                            ProfileMenuItem(icon: "gear", title: "Settings", color: .textSecondary)
                        }
                        
                        Divider().padding(.leading, 60)
                        
                        NavigationLink(destination: HelpSupportView()) {
                            ProfileMenuItem(icon: "questionmark.circle.fill", title: "Help & Support", color: .info)
                        }
                    }
                    .background(Color.cardBackground)
                    .cornerRadius(AppRadius.md)
                    
                    // Logout
                    Button(action: {
                        authManager.logout()
                    }) {
                        HStack {
                            Image(systemName: "rectangle.portrait.and.arrow.right")
                                .font(.system(size: 20))
                            Text("Logout")
                                .font(.system(size: 17, weight: .medium))
                        }
                        .foregroundColor(.error)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.cardBackground)
                        .cornerRadius(AppRadius.md)
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Profile")
        .sheet(isPresented: $showEditProfile) {
            EditProfileView()
        }
    }
}

// MARK: - Profile Menu Item
struct ProfileMenuItem: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(color)
                .frame(width: 28)
            
            Text(title)
                .font(.system(size: 17))
                .foregroundColor(.textPrimary)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.system(size: 14))
                .foregroundColor(.textTertiary)
        }
        .padding()
    }
}

// MARK: - Edit Profile View
struct EditProfileView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var authManager: AuthManager
    
    @State private var name = ""
    @State private var phone = ""
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        Image(systemName: "person.circle.fill")
                            .font(.system(size: 100))
                            .foregroundColor(.primary)
                        
                        VStack(spacing: 20) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Full Name")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.textPrimary)
                                
                                TextField("Enter your name", text: $name)
                                    .textFieldStyle()
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Phone")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.textPrimary)
                                
                                TextField("Enter your phone", text: $phone)
                                    .textFieldStyle()
                                    .keyboardType(.phonePad)
                            }
                            
                            Button(action: {
                                authManager.updateProfile(name: name, phone: phone)
                                dismiss()
                            }) {
                                Text("Save Changes")
                                    .primaryButton()
                            }
                            .disabled(name.isEmpty || phone.isEmpty)
                            .opacity((name.isEmpty || phone.isEmpty) ? 0.5 : 1.0)
                        }
                        .padding(.horizontal)
                    }
                    .padding()
                }
            }
            .navigationTitle("Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .onAppear {
                if let user = authManager.currentUser {
                    name = user.name
                    phone = user.phone
                }
            }
        }
    }
}
