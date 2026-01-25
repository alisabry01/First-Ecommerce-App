//
//  SettingsView.swift
//  Shefra
//
//  Settings view
//

import SwiftUI

struct SettingsView: View {
    @State private var notificationsEnabled = true
    @State private var darkModeEnabled = false
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 0) {
                    // Account Settings
                    VStack(alignment: .leading, spacing: 12) {
                        Text("ACCOUNT")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.textSecondary)
                            .padding(.horizontal)
                            .padding(.top)
                        
                        SettingsRow(icon: "person.fill", title: "Edit Profile", color: .primary) {
                            // Navigate to edit profile
                        }
                        
                        Divider().padding(.leading, 60)
                        
                        SettingsRow(icon: "lock.shield.fill", title: "Change Password", color: .primary) {
                            // Navigate to change password
                        }
                    }
                    .padding(.vertical, 12)
                    .background(Color.cardBackground)
                    .cornerRadius(AppRadius.md)
                    
                    // App Settings
                    VStack(alignment: .leading, spacing: 12) {
                        Text("APP SETTINGS")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.textSecondary)
                            .padding(.horizontal)
                            .padding(.top)
                        
                        ToggleRow(icon: "bell.fill", title: "Notifications", isOn: $notificationsEnabled, color: .warning)
                        
                        Divider().padding(.leading, 60)
                        
                        ToggleRow(icon: "moon.fill", title: "Dark Mode", isOn: $darkModeEnabled, color: .textSecondary)
                        
                        Divider().padding(.leading, 60)
                        
                        SettingsRow(icon: "globe", title: "Language", color: .primary) {
                            // Navigate to language settings
                        }
                    }
                    .padding(.vertical, 12)
                    .background(Color.cardBackground)
                    .cornerRadius(AppRadius.md)
                    
                    // Support
                    VStack(alignment: .leading, spacing: 12) {
                        Text("SUPPORT")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.textSecondary)
                            .padding(.horizontal)
                            .padding(.top)
                        
                        SettingsRow(icon: "questionmark.circle.fill", title: "Help Center", color: .info) {
                            // Navigate to help center
                        }
                        
                        Divider().padding(.leading, 60)
                        
                        SettingsRow(icon: "exclamationmark.triangle.fill", title: "Report a Problem", color: .warning) {
                            // Navigate to report problem
                        }
                        
                        Divider().padding(.leading, 60)
                        
                        SettingsRow(icon: "doc.text.fill", title: "Terms of Service", color: .primary) {
                            // Navigate to terms
                        }
                        
                        Divider().padding(.leading, 60)
                        
                        SettingsRow(icon: "doc.text.fill", title: "Privacy Policy", color: .primary) {
                            // Navigate to privacy policy
                        }
                    }
                    .padding(.vertical, 12)
                    .background(Color.cardBackground)
                    .cornerRadius(AppRadius.md)
                    
                    // App Info
                    VStack(spacing: 8) {
                        Text("Shefra v1.0.0")
                            .font(.system(size: 14))
                            .foregroundColor(.textTertiary)
                        Text("© 2026 Shefra. All rights reserved.")
                            .font(.system(size: 12))
                            .foregroundColor(.textTertiary)
                    }
                    .padding(.top, 32)
                }
                .padding()
            }
        }
        .navigationTitle("Settings")
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    let color: Color
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack {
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
        .buttonStyle(PlainButtonStyle())
    }
}

struct ToggleRow: View {
    let icon: String
    let title: String
    @Binding var isOn: Bool
    let color: Color
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(color)
                .frame(width: 28)
            
            Text(title)
                .font(.system(size: 17))
                .foregroundColor(.textPrimary)
            
            Spacer()
            
            Toggle("", isOn: $isOn)
        }
        .padding()
    }
}
