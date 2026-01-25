//
//  RegisterView.swift
//  Shefra
//
//  Registration screen
//

import SwiftUI

struct RegisterView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var authManager: AuthManager
    @State private var name = ""
    @State private var email = ""
    @State private var phone = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var isLoading = false
    @State private var showError = false
    @State private var errorMessage = ""
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        // Header
                        VStack(spacing: 8) {
                            Text("Create Account")
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(.textPrimary)
                            
                            Text("Join Shefra for fresh groceries")
                                .font(.system(size: 15))
                                .foregroundColor(.textSecondary)
                        }
                        .padding(.top, 32)
                        
                        // Registration Form
                        VStack(spacing: 20) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Full Name")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.textPrimary)
                                
                                TextField("Enter your name", text: $name)
                                    .textFieldStyle()
                            }
                            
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
                                Text("Phone")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.textPrimary)
                                
                                TextField("Enter your phone", text: $phone)
                                    .textFieldStyle()
                                    .keyboardType(.phonePad)
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Password")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.textPrimary)
                                
                                SecureField("Enter your password", text: $password)
                                    .textFieldStyle()
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Confirm Password")
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(.textPrimary)
                                
                                SecureField("Confirm your password", text: $confirmPassword)
                                    .textFieldStyle()
                            }
                            
                            Button(action: {
                                Task {
                                    await register()
                                }
                            }) {
                                if isLoading {
                                    ProgressView()
                                        .tint(.white)
                                } else {
                                    Text("Create Account")
                                }
                            }
                            .primaryButton()
                            .disabled(isLoading || !isFormValid)
                            .padding(.top, 8)
                        }
                        .padding(.horizontal, 24)
                        
                        Spacer()
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .alert("Error", isPresented: $showError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(errorMessage)
            }
        }
    }
    
    private var isFormValid: Bool {
        !name.isEmpty && !email.isEmpty && !phone.isEmpty &&
        !password.isEmpty && password == confirmPassword
    }
    
    private func register() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            try await authManager.register(name: name, email: email, phone: phone, password: password)
            dismiss()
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
