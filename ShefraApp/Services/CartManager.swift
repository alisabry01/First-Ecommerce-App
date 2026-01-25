//
//  CartManager.swift
//  Shefra
//
//  Shopping cart state management
//

import SwiftUI
import Combine

class CartManager: ObservableObject {
    static let shared = CartManager()
    
    @Published var items: [CartItem] = [] {
        didSet {
            saveCartData()
        }
    }
    
    private let userDefaults = UserDefaults.standard
    private let cartKey = "cartItems"
    private let queue = DispatchQueue(label: "com.shefra.cart", attributes: .concurrent)
    
    private init() {
        loadPersistedData()
    }
    
    var itemCount: Int {
        items.reduce(0) { $0 + $1.quantity }
    }
    
    var subtotal: Double {
        items.reduce(0) { $0 + $1.totalPrice }
    }
    
    var deliveryFee: Double {
        subtotal > 0 ? 5.99 : 0
    }
    
    var tax: Double {
        subtotal * 0.08 // 8% tax
    }
    
    var total: Double {
        subtotal + deliveryFee + tax
    }
    
    func addItem(_ product: Product, quantity: Int = 1) -> Result<Void, CartError> {
        return queue.sync {
            // Validate stock
            let currentQuantity = self.quantity(for: product)
            if currentQuantity + quantity > product.stock {
                return .failure(.insufficientStock)
            }
            
            if let index = items.firstIndex(where: { $0.product.id == product.id }) {
                items[index].quantity += quantity
            } else {
                let cartItem = CartItem(product: product, quantity: quantity)
                items.append(cartItem)
            }
            return .success(())
        }
    }
    
    func removeItem(_ item: CartItem) {
        queue.sync(flags: .barrier) {
            items.removeAll { $0.id == item.id }
        }
    }
    
    func updateQuantity(for item: CartItem, quantity: Int) -> Result<Void, CartError> {
        return queue.sync(flags: .barrier) {
            guard let index = items.firstIndex(where: { $0.id == item.id }) else {
                return .failure(.itemNotFound)
            }
            
            if quantity > 0 {
                if quantity > items[index].product.stock {
                    return .failure(.insufficientStock)
                }
                items[index].quantity = quantity
            } else {
                items.remove(at: index)
            }
            return .success(())
        }
    }
    
    func clearCart() {
        queue.sync(flags: .barrier) {
            items.removeAll()
        }
    }
    
    func contains(_ product: Product) -> Bool {
        queue.sync {
            items.contains { $0.product.id == product.id }
        }
    }
    
    func quantity(for product: Product) -> Int {
        queue.sync {
            items.first { $0.product.id == product.id }?.quantity ?? 0
        }
    }
    
    // MARK: - Data Persistence
    private func saveCartData() {
        if let encoded = try? JSONEncoder().encode(items) {
            userDefaults.set(encoded, forKey: cartKey)
        }
    }
    
    private func loadPersistedData() {
        if let data = userDefaults.data(forKey: cartKey),
           let decoded = try? JSONDecoder().decode([CartItem].self, from: data) {
            items = decoded
        }
    }
}

enum CartError: LocalizedError {
    case insufficientStock
    case itemNotFound
    
    var errorDescription: String? {
        switch self {
        case .insufficientStock:
            return "Not enough stock available"
        case .itemNotFound:
            return "Item not found in cart"
        }
    }
}
