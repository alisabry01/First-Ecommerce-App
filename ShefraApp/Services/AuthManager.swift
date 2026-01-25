//
//  AuthManager.swift
//  Shefra
//
//  Authentication state management
//

import SwiftUI
import Combine

class AuthManager: ObservableObject {
    static let shared = AuthManager()
    
    @Published var isAuthenticated = false
    @Published var currentUser: User?
    
    private let userDefaults = UserDefaults.standard
    private let isAuthenticatedKey = "isAuthenticated"
    private let userKey = "currentUser"
    
    private init() {
        loadPersistedData()
    }
    
    // Mock login with validation
    func login(email: String, password: String) async throws {
        // Validate inputs
        guard !email.isEmpty else {
            throw ValidationError.emptyField("Email")
        }
        guard !password.isEmpty else {
            throw ValidationError.emptyField("Password")
        }
        guard ValidationUtils.isValidEmail(email) else {
            throw ValidationError.invalidEmail
        }
        guard ValidationUtils.isValidPassword(password) else {
            throw ValidationError.invalidPassword
        }
        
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
            self.saveUserData()
        }
    }
    
    // Mock register with validation
    func register(name: String, email: String, phone: String, password: String) async throws {
        // Validate inputs
        guard !name.isEmpty else {
            throw ValidationError.emptyField("Name")
        }
        guard !email.isEmpty else {
            throw ValidationError.emptyField("Email")
        }
        guard !phone.isEmpty else {
            throw ValidationError.emptyField("Phone")
        }
        guard !password.isEmpty else {
            throw ValidationError.emptyField("Password")
        }
        guard ValidationUtils.isValidName(name) else {
            throw ValidationError.invalidName
        }
        guard ValidationUtils.isValidEmail(email) else {
            throw ValidationError.invalidEmail
        }
        guard ValidationUtils.isValidPhone(phone) else {
            throw ValidationError.invalidPhone
        }
        guard ValidationUtils.isValidPassword(password) else {
            throw ValidationError.invalidPassword
        }
        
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
            self.saveUserData()
        }
    }
    
    func logout() {
        currentUser = nil
        isAuthenticated = false
        clearUserData()
    }
    
    func updateProfile(name: String, phone: String) {
        currentUser?.name = name
        currentUser?.phone = phone
        saveUserData()
    }
    
    // MARK: - Data Persistence
    private func saveUserData() {
        userDefaults.set(isAuthenticated, forKey: isAuthenticatedKey)
        if let user = currentUser,
           let encoded = try? JSONEncoder().encode(user) {
            userDefaults.set(encoded, forKey: userKey)
        }
    }
    
    private func loadPersistedData() {
        isAuthenticated = userDefaults.bool(forKey: isAuthenticatedKey)
        if let data = userDefaults.data(forKey: userKey),
           let decoded = try? JSONDecoder().decode(User.self, from: data) {
            currentUser = decoded
        }
    }
    
    private func clearUserData() {
        userDefaults.removeObject(forKey: isAuthenticatedKey)
        userDefaults.removeObject(forKey: userKey)
    }
}
