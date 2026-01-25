//
//  ValidationUtils.swift
//  Shefra
//
//  Input validation utilities
//

import Foundation

struct ValidationUtils {
    
    static func isValidEmail(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
    
    static func isValidPhone(_ phone: String) -> Bool {
        let phoneRegex = "^\\+?[0-9]{10,15}$"
        let phonePredicate = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        return phonePredicate.evaluate(with: phone.filter { $0 != " " && $0 != "-" && $0 != "(" && $0 != ")" })
    }
    
    static func isValidPassword(_ password: String) -> Bool {
        return password.count >= 6
    }
    
    static func isValidName(_ name: String) -> Bool {
        return !name.trimmingCharacters(in: .whitespaces).isEmpty && name.count >= 2
    }
    
    static func isValidZipCode(_ zipCode: String) -> Bool {
        let zipRegex = "^[0-9]{5}(-[0-9]{4})?$"
        let zipPredicate = NSPredicate(format: "SELF MATCHES %@", zipRegex)
        return zipPredicate.evaluate(with: zipCode)
    }
}

enum ValidationError: LocalizedError {
    case invalidEmail
    case invalidPhone
    case invalidPassword
    case invalidName
    case invalidZipCode
    case emptyField(String)
    
    var errorDescription: String? {
        switch self {
        case .invalidEmail:
            return "Please enter a valid email address"
        case .invalidPhone:
            return "Please enter a valid phone number"
        case .invalidPassword:
            return "Password must be at least 6 characters"
        case .invalidName:
            return "Name must be at least 2 characters"
        case .invalidZipCode:
            return "Please enter a valid zip code"
        case .emptyField(let field):
            return "\(field) cannot be empty"
        }
    }
}
