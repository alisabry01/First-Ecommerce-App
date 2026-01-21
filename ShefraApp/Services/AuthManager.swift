//
//  AuthManager.swift
//  Shefra
//
//  Authentication state management
//

import SwiftUI
import Combine

class AuthManager: ObservableObject {
    @Published var isAuthenticated = false
    @Published var currentUser: User?
    
    // Mock login
    func login(email: String, password: String) async throws {
        // Simulate network delay
        try await Task.sleep(nanoseconds: 1_000_000_000)
        
        // Mock user
        let user = User(
            name: "John Doe",
            email: email,
            phone: "+1 234 567 8900",
            photoURL: "person.circle.fill",
            addresses: [
                Address(
                    label: "Home",
                    street: "123 Main St",
                    city: "San Francisco",
                    state: "CA",
                    zipCode: "94102",
                    isDefault: true
                )
            ]
        )
        
        await MainActor.run {
            self.currentUser = user
            self.isAuthenticated = true
        }
    }
    
    // Mock register
    func register(name: String, email: String, phone: String, password: String) async throws {
        // Simulate network delay
        try await Task.sleep(nanoseconds: 1_000_000_000)
        
        let user = User(
            name: name,
            email: email,
            phone: phone,
            photoURL: "person.circle.fill"
        )
        
        await MainActor.run {
            self.currentUser = user
            self.isAuthenticated = true
        }
    }
    
    func logout() {
        currentUser = nil
        isAuthenticated = false
    }
    
    func updateProfile(name: String, phone: String) {
        currentUser?.name = name
        currentUser?.phone = phone
    }
}
