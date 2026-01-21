//
//  Models.swift
//  Shefra
//
//  Core data models for the grocery marketplace app
//

import Foundation
import SwiftUI

// MARK: - User
struct User: Identifiable, Codable {
    let id: String
    var name: String
    var email: String
    var phone: String
    var photoURL: String?
    var addresses: [Address]
    var isVendor: Bool
    var vendorId: String?
    
    init(id: String = UUID().uuidString,
         name: String,
         email: String,
         phone: String,
         photoURL: String? = nil,
         addresses: [Address] = [],
         isVendor: Bool = false,
         vendorId: String? = nil) {
        self.id = id
        self.name = name
        self.email = email
        self.phone = phone
        self.photoURL = photoURL
        self.addresses = addresses
        self.isVendor = isVendor
        self.vendorId = vendorId
    }
}

// MARK: - Address
struct Address: Identifiable, Codable, Hashable {
    let id: String
    var label: String // Home, Work, etc.
    var street: String
    var city: String
    var state: String
    var zipCode: String
    var country: String
    var isDefault: Bool
    
    var fullAddress: String {
        "\(street), \(city), \(state) \(zipCode), \(country)"
    }
    
    init(id: String = UUID().uuidString,
         label: String,
         street: String,
         city: String,
         state: String,
         zipCode: String,
         country: String = "USA",
         isDefault: Bool = false) {
        self.id = id
        self.label = label
        self.street = street
        self.city = city
        self.state = state
        self.zipCode = zipCode
        self.country = country
        self.isDefault = isDefault
    }
}

// MARK: - Category
struct Category: Identifiable, Codable, Hashable {
    let id: String
    var name: String
    var icon: String
    var color: String
    
    init(id: String = UUID().uuidString,
         name: String,
         icon: String,
         color: String) {
        self.id = id
        self.name = name
        self.icon = icon
        self.color = color
    }
}

// MARK: - Vendor
struct Vendor: Identifiable, Codable, Hashable {
    let id: String
    var name: String
    var description: String
    var logo: String
    var banner: String
    var rating: Double
    var reviewCount: Int
    var categories: [String]
    var deliveryTime: String
    var minimumOrder: Double
    var deliveryFee: Double
    var isOpen: Bool
    
    init(id: String = UUID().uuidString,
         name: String,
         description: String,
         logo: String,
         banner: String,
         rating: Double,
         reviewCount: Int,
         categories: [String],
         deliveryTime: String,
         minimumOrder: Double,
         deliveryFee: Double,
         isOpen: Bool = true) {
        self.id = id
        self.name = name
        self.description = description
        self.logo = logo
        self.banner = banner
        self.rating = rating
        self.reviewCount = reviewCount
        self.categories = categories
        self.deliveryTime = deliveryTime
        self.minimumOrder = minimumOrder
        self.deliveryFee = deliveryFee
        self.isOpen = isOpen
    }
}

// MARK: - Product
struct Product: Identifiable, Codable, Hashable {
    let id: String
    var name: String
    var description: String
    var price: Double
    var originalPrice: Double?
    var images: [String]
    var category: String
    var vendorId: String
    var vendorName: String
    var unit: String // kg, lb, piece, etc.
    var stock: Int
    var rating: Double
    var reviewCount: Int
    var isFeatured: Bool
    var discount: Int? // Percentage
    
    var discountedPrice: Double {
        if let discount = discount {
            return price * (1 - Double(discount) / 100)
        }
        return price
    }
    
    var hasDiscount: Bool {
        discount != nil && discount! > 0
    }
    
    init(id: String = UUID().uuidString,
         name: String,
         description: String,
         price: Double,
         originalPrice: Double? = nil,
         images: [String],
         category: String,
         vendorId: String,
         vendorName: String,
         unit: String = "piece",
         stock: Int,
         rating: Double = 0.0,
         reviewCount: Int = 0,
         isFeatured: Bool = false,
         discount: Int? = nil) {
        self.id = id
        self.name = name
        self.description = description
        self.price = price
        self.originalPrice = originalPrice
        self.images = images
        self.category = category
        self.vendorId = vendorId
        self.vendorName = vendorName
        self.unit = unit
        self.stock = stock
        self.rating = rating
        self.reviewCount = reviewCount
        self.isFeatured = isFeatured
        self.discount = discount
    }
}

// MARK: - Cart Item
struct CartItem: Identifiable, Codable {
    let id: String
    var product: Product
    var quantity: Int
    
    var totalPrice: Double {
        product.discountedPrice * Double(quantity)
    }
    
    init(id: String = UUID().uuidString,
         product: Product,
         quantity: Int = 1) {
        self.id = id
        self.product = product
        self.quantity = quantity
    }
}

// MARK: - Order Status
enum OrderStatus: String, Codable, CaseIterable {
    case pending = "Pending"
    case confirmed = "Confirmed"
    case preparing = "Preparing"
    case outForDelivery = "Out for Delivery"
    case delivered = "Delivered"
    case cancelled = "Cancelled"
    
    var icon: String {
        switch self {
        case .pending: return "clock.fill"
        case .confirmed: return "checkmark.circle.fill"
        case .preparing: return "bag.fill"
        case .outForDelivery: return "car.fill"
        case .delivered: return "checkmark.seal.fill"
        case .cancelled: return "xmark.circle.fill"
        }
    }
    
    var color: Color {
        switch self {
        case .pending: return .orange
        case .confirmed: return .blue
        case .preparing: return .purple
        case .outForDelivery: return .indigo
        case .delivered: return .green
        case .cancelled: return .red
        }
    }
}

// MARK: - Order
struct Order: Identifiable, Codable {
    let id: String
    var orderNumber: String
    var items: [CartItem]
    var subtotal: Double
    var deliveryFee: Double
    var tax: Double
    var total: Double
    var status: OrderStatus
    var deliveryAddress: Address
    var paymentMethod: PaymentMethod
    var vendor: Vendor
    var createdAt: Date
    var estimatedDelivery: Date
    var trackingUpdates: [TrackingUpdate]
    
    init(id: String = UUID().uuidString,
         orderNumber: String,
         items: [CartItem],
         subtotal: Double,
         deliveryFee: Double,
         tax: Double,
         total: Double,
         status: OrderStatus = .pending,
         deliveryAddress: Address,
         paymentMethod: PaymentMethod,
         vendor: Vendor,
         createdAt: Date = Date(),
         estimatedDelivery: Date,
         trackingUpdates: [TrackingUpdate] = []) {
        self.id = id
        self.orderNumber = orderNumber
        self.items = items
        self.subtotal = subtotal
        self.deliveryFee = deliveryFee
        self.tax = tax
        self.total = total
        self.status = status
        self.deliveryAddress = deliveryAddress
        self.paymentMethod = paymentMethod
        self.vendor = vendor
        self.createdAt = createdAt
        self.estimatedDelivery = estimatedDelivery
        self.trackingUpdates = trackingUpdates
    }
}

// MARK: - Tracking Update
struct TrackingUpdate: Identifiable, Codable {
    let id: String
    var status: OrderStatus
    var message: String
    var timestamp: Date
    
    init(id: String = UUID().uuidString,
         status: OrderStatus,
         message: String,
         timestamp: Date = Date()) {
        self.id = id
        self.status = status
        self.message = message
        self.timestamp = timestamp
    }
}

// MARK: - Payment Method
struct PaymentMethod: Identifiable, Codable, Hashable {
    let id: String
    var type: PaymentType
    var last4: String?
    var cardBrand: String?
    var isDefault: Bool
    
    var displayName: String {
        switch type {
        case .creditCard:
            return "\(cardBrand ?? "Card") •••• \(last4 ?? "")"
        case .debitCard:
            return "Debit •••• \(last4 ?? "")"
        case .applePay:
            return "Apple Pay"
        case .cash:
            return "Cash on Delivery"
        }
    }
    
    var icon: String {
        switch type {
        case .creditCard, .debitCard:
            return "creditcard.fill"
        case .applePay:
            return "apple.logo"
        case .cash:
            return "dollarsign.circle.fill"
        }
    }
    
    init(id: String = UUID().uuidString,
         type: PaymentType,
         last4: String? = nil,
         cardBrand: String? = nil,
         isDefault: Bool = false) {
        self.id = id
        self.type = type
        self.last4 = last4
        self.cardBrand = cardBrand
        self.isDefault = isDefault
    }
}

enum PaymentType: String, Codable {
    case creditCard = "Credit Card"
    case debitCard = "Debit Card"
    case applePay = "Apple Pay"
    case cash = "Cash on Delivery"
}

// MARK: - Review
struct Review: Identifiable, Codable {
    let id: String
    var productId: String
    var userId: String
    var userName: String
    var userPhoto: String?
    var rating: Double
    var title: String
    var comment: String
    var images: [String]
    var createdAt: Date
    var helpfulCount: Int
    
    init(id: String = UUID().uuidString,
         productId: String,
         userId: String,
         userName: String,
         userPhoto: String? = nil,
         rating: Double,
         title: String,
         comment: String,
         images: [String] = [],
         createdAt: Date = Date(),
         helpfulCount: Int = 0) {
        self.id = id
        self.productId = productId
        self.userId = userId
        self.userName = userName
        self.userPhoto = userPhoto
        self.rating = rating
        self.title = title
        self.comment = comment
        self.images = images
        self.createdAt = createdAt
        self.helpfulCount = helpfulCount
    }
}
