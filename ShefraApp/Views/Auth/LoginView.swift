//
//  LoginView.swift
//  Shefra
//
//  Login screen
//

import SwiftUI

struct LoginView: View {
    @EnvironmentObject var authManager: AuthManager
    @State private var email = ""
    @State private var password = ""
    @State private var isLoading = false
    @State private var showError = false
    @State private var errorMessage = ""
    @State private var showRegister = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 32) {
                        // Logo and Title
                        VStack(spacing: 16) {
                            Text("🛒")
                                .font(.system(size: 80))
                            
                            Text("Shefra")
                                .font(.system(size: 40, weight: .bold))
                                .foregroundColor(.primary)
                            
                            Text("Fresh groceries at your doorstep")
                                .font(.system(size: 17))
                                .foregroundColor(.textSecondary)
                        }
                        .padding(.top, 60)
                        
                        // Login Form
                        VStack(spacing: 20) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Email")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.textPrimary)
                                
                                TextField("Enter your email", text: $email)
                                    .textFieldStyle()
                                    .keyboardType(.emailAddress)
                                    .autocapitalization(.none)
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Password")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.textPrimary)
                                
                                SecureField("Enter your password", text: $password)
                                    .textFieldStyle()
                            }
                            
                            Button(action: {
                                Task {
                                    await login()
                                }
                            }) {
                                if isLoading {
                                    ProgressView()
                                        .tint(.white)
                                } else {
                                    Text("Sign In")
                                }
                            }
                            .primaryButton()
                            .disabled(isLoading || email.isEmpty || password.isEmpty)
                            .padding(.top, 8)
                            
                            Button(action: {
                                showRegister = true
                            }) {
                                Text("Don't have an account? Sign Up")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.primary)
                            }
                            .padding(.top, 8)
                        }
                        .padding(.horizontal, 24)
                        
                        // Demo Credentials
                        VStack(spacing: 8) {
                            Text("Demo Account")
                                .font(.system(size: 13, weight: .semibold))
                                .foregroundColor(.textSecondary)
                            Text("Use any email and password")
                                .font(.system(size: 12))
                                .foregroundColor(.textTertiary)
                        }
                        .padding()
                        .background(Color.info.opacity(0.1))
                        .cornerRadius(AppRadius.md)
                        .padding(.horizontal, 24)
                        
                        Spacer()
                    }
                }
            }
            .alert("Error", isPresented: $showError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(errorMessage)
            }
            .sheet(isPresented: $showRegister) {
                RegisterView()
            }
        }
    }
    
    private func login() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            try await authManager.login(email: email, password: password)
        } catch {
            if let validationError = error as? ValidationError {
                errorMessage = validationError.errorDescription ?? "Unknown error"
            } else {
                errorMessage = error.localizedDescription
            }
            showError = true
        }
    }
}
