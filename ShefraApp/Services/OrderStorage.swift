//
//  OrderStorage.swift
//  Shefra
//
//  Order persistence manager
//

import Foundation

class OrderStorage {
    static let shared = OrderStorage()
    
    private let userDefaults = UserDefaults.standard
    private let ordersKey = "userOrders"
    
    private init() {}
    
    func saveOrder(_ order: Order) {
        var orders = getAllOrders()
        orders.insert(order, at: 0) // Insert at beginning (newest first)
        
        if let encoded = try? JSONEncoder().encode(orders) {
            userDefaults.set(encoded, forKey: ordersKey)
        }
    }
    
    func getAllOrders() -> [Order] {
        if let data = userDefaults.data(forKey: ordersKey),
           let decoded = try? JSONDecoder().decode([Order].self, from: data) {
            return decoded
        }
        return []
    }
    
    func getOrder(byId id: String) -> Order? {
        getAllOrders().first { $0.id == id }
    }
    
    func clearAllOrders() {
        userDefaults.removeObject(forKey: ordersKey)
    }
}
