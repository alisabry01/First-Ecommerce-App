//
//  CartManager.swift
//  Shefra
//
//  Shopping cart state management
//

import SwiftUI
import Combine

class CartManager: ObservableObject {
    @Published var items: [CartItem] = []
    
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
    
    func addItem(_ product: Product, quantity: Int = 1) {
        if let index = items.firstIndex(where: { $0.product.id == product.id }) {
            items[index].quantity += quantity
        } else {
            let cartItem = CartItem(product: product, quantity: quantity)
            items.append(cartItem)
        }
    }
    
    func removeItem(_ item: CartItem) {
        items.removeAll { $0.id == item.id }
    }
    
    func updateQuantity(for item: CartItem, quantity: Int) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            if quantity > 0 {
                items[index].quantity = quantity
            } else {
                items.remove(at: index)
            }
        }
    }
    
    func clearCart() {
        items.removeAll()
    }
    
    func contains(_ product: Product) -> Bool {
        items.contains { $0.product.id == product.id }
    }
    
    func quantity(for product: Product) -> Int {
        items.first { $0.product.id == product.id }?.quantity ?? 0
    }
}
