//
//  UnitTests.swift
//  ShefraAppTests
//
//  Unit tests for services and utilities
//

import XCTest
@testable import Shefra

final class UnitTests: XCTestCase {
    
    override func setUpWithError() throws {
        CartManager.shared.clearCart()
        AuthManager.shared.logout()
    }
    
    override func tearDownWithError() throws {
        CartManager.shared.clearCart()
        AuthManager.shared.logout()
    }
    
    // MARK: - Validation Tests
    
    func test_ValidEmail() {
        XCTAssertTrue(ValidationUtils.isValidEmail("test@example.com"))
        XCTAssertTrue(ValidationUtils.isValidEmail("user.name@domain.co.uk"))
        XCTAssertTrue(ValidationUtils.isValidEmail("user+tag@example.com"))
    }
    
    func test_InvalidEmail() {
        XCTAssertFalse(ValidationUtils.isValidEmail("invalid"))
        XCTAssertFalse(ValidationUtils.isValidEmail("@example.com"))
        XCTAssertFalse(ValidationUtils.isValidEmail("user@"))
        XCTAssertFalse(ValidationUtils.isValidEmail("user @example.com"))
    }
    
    func test_ValidPhone() {
        XCTAssertTrue(ValidationUtils.isValidPhone("+112345678900"))
        XCTAssertTrue(ValidationUtils.isValidPhone("1234567890"))
        XCTAssertTrue(ValidationUtils.isValidPhone("123456789012345"))
    }
    
    func test_InvalidPhone() {
        XCTAssertFalse(ValidationUtils.isValidPhone("123"))
        XCTAssertFalse(ValidationUtils.isValidPhone("abc1234567"))
    }
    
    func test_ValidPassword() {
        XCTAssertTrue(ValidationUtils.isValidPassword("123456"))
        XCTAssertTrue(ValidationUtils.isValidPassword("password"))
        XCTAssertTrue(ValidationUtils.isValidPassword("SecurePass123"))
    }
    
    func test_InvalidPassword() {
        XCTAssertFalse(ValidationUtils.isValidPassword("12345"))
        XCTAssertFalse(ValidationUtils.isValidPassword(""))
    }
    
    func test_ValidName() {
        XCTAssertTrue(ValidationUtils.isValidName("John Doe"))
        XCTAssertTrue(ValidationUtils.isValidName("Alice"))
    }
    
    func test_InvalidName() {
        XCTAssertFalse(ValidationUtils.isValidName(""))
        XCTAssertFalse(ValidationUtils.isValidName("  "))
        XCTAssertFalse(ValidationUtils.isValidName("A"))
    }
    
    func test_ValidZipCode() {
        XCTAssertTrue(ValidationUtils.isValidZipCode("12345"))
        XCTAssertTrue(ValidationUtils.isValidZipCode("12345-6789"))
    }
    
    func test_InvalidZipCode() {
        XCTAssertFalse(ValidationUtils.isValidZipCode("1234"))
        XCTAssertFalse(ValidationUtils.isValidZipCode("123456"))
        XCTAssertFalse(ValidationUtils.isValidZipCode("abcde"))
    }
    
    // MARK: - Cart Manager Tests
    
    func test_AddItemToCart() {
        let product = MockDataService.shared.products.first!
        let result = CartManager.shared.addItem(product)
        
        XCTAssertTrue(result == .success)
        XCTAssertEqual(CartManager.shared.itemCount, 1)
        XCTAssertTrue(CartManager.shared.contains(product))
    }
    
    func test_AddDuplicateItemIncrementsQuantity() {
        let product = MockDataService.shared.products.first!
        CartManager.shared.addItem(product, quantity: 1)
        CartManager.shared.addItem(product, quantity: 2)
        
        XCTAssertEqual(CartManager.shared.itemCount, 3)
        XCTAssertEqual(CartManager.shared.quantity(for: product), 3)
    }
    
    func test_RemoveItemFromCart() {
        let product = MockDataService.shared.products.first!
        CartManager.shared.addItem(product)
        let cartItem = CartManager.shared.items.first!
        
        CartManager.shared.removeItem(cartItem)
        
        XCTAssertEqual(CartManager.shared.itemCount, 0)
        XCTAssertFalse(CartManager.shared.contains(product))
    }
    
    func test_UpdateQuantity() {
        let product = MockDataService.shared.products.first!
        CartManager.shared.addItem(product, quantity: 1)
        let cartItem = CartManager.shared.items.first!
        
        CartManager.shared.updateQuantity(for: cartItem, quantity: 5)
        
        XCTAssertEqual(CartManager.shared.quantity(for: product), 5)
    }
    
    func test_ClearCart() {
        let product1 = MockDataService.shared.products[0]
        let product2 = MockDataService.shared.products[1]
        CartManager.shared.addItem(product1, quantity: 2)
        CartManager.shared.addItem(product2, quantity: 3)
        
        CartManager.shared.clearCart()
        
        XCTAssertEqual(CartManager.shared.itemCount, 0)
        XCTAssertTrue(CartManager.shared.items.isEmpty)
    }
    
    func test_CartPriceCalculations() {
        let product = MockDataService.shared.products.first!
        CartManager.shared.addItem(product, quantity: 2)
        
        let expectedSubtotal = product.discountedPrice * 2
        XCTAssertEqual(CartManager.shared.subtotal, expectedSubtotal, accuracy: 0.01)
        XCTAssertEqual(CartManager.shared.tax, expectedSubtotal * 0.08, accuracy: 0.01)
        XCTAssertEqual(CartManager.shared.deliveryFee, 5.99, accuracy: 0.01)
        XCTAssertEqual(CartManager.shared.total, expectedSubtotal + 5.99 + (expectedSubtotal * 0.08), accuracy: 0.01)
    }
    
    func test_AddItemExceedingStock() {
        let product = MockDataService.shared.products.first!
        let result = CartManager.shared.addItem(product, quantity: product.stock + 10)
        
        XCTAssertEqual(result, .failure(.insufficientStock))
    }
    
    func test_UpdateQuantityExceedingStock() {
        let product = MockDataService.shared.products.first!
        CartManager.shared.addItem(product, quantity: 1)
        let cartItem = CartManager.shared.items.first!
        
        let result = CartManager.shared.updateQuantity(for: cartItem, quantity: product.stock + 5)
        
        XCTAssertEqual(result, .failure(.insufficientStock))
    }
    
    // MARK: - Product Tests
    
    func test_ProductDiscountedPrice() {
        let product = Product(
            name: "Test Product",
            description: "Test",
            price: 10.0,
            images: ["📦"],
            category: "Test",
            vendorId: "1",
            vendorName: "Test Vendor",
            stock: 10,
            discount: 20
        )
        
        XCTAssertEqual(product.discountedPrice, 8.0, accuracy: 0.01)
    }
    
    func test_ProductNoDiscount() {
        let product = Product(
            name: "Test Product",
            description: "Test",
            price: 10.0,
            images: ["📦"],
            category: "Test",
            vendorId: "1",
            vendorName: "Test Vendor",
            stock: 10
        )
        
        XCTAssertEqual(product.discountedPrice, 10.0, accuracy: 0.01)
        XCTAssertFalse(product.hasDiscount)
    }
    
    func test_ProductHasDiscount() {
        let product = Product(
            name: "Test Product",
            description: "Test",
            price: 10.0,
            images: ["📦"],
            category: "Test",
            vendorId: "1",
            vendorName: "Test Vendor",
            stock: 10,
            discount: 15
        )
        
        XCTAssertTrue(product.hasDiscount)
    }
    
    // MARK: - Address Tests
    
    func test_FullAddressFormatting() {
        let address = Address(
            label: "Home",
            street: "123 Main St",
            city: "San Francisco",
            state: "CA",
            zipCode: "94102",
            country: "USA"
        )
        
        XCTAssertEqual(address.fullAddress, "123 Main St, San Francisco, CA 94102, USA")
    }
    
    // MARK: - Order Tests
    
    func test_OrderStatusIcons() {
        XCTAssertEqual(OrderStatus.pending.icon, "clock.fill")
        XCTAssertEqual(OrderStatus.confirmed.icon, "checkmark.circle.fill")
        XCTAssertEqual(OrderStatus.preparing.icon, "bag.fill")
        XCTAssertEqual(OrderStatus.outForDelivery.icon, "car.fill")
        XCTAssertEqual(OrderStatus.delivered.icon, "checkmark.seal.fill")
        XCTAssertEqual(OrderStatus.cancelled.icon, "xmark.circle.fill")
    }
    
    func test_OrderStatusColors() {
        XCTAssertTrue(OrderStatus.pending.color == .orange)
        XCTAssertTrue(OrderStatus.confirmed.color == .blue)
        XCTAssertTrue(OrderStatus.preparing.color == .purple)
        XCTAssertTrue(OrderStatus.outForDelivery.color == .indigo)
        XCTAssertTrue(OrderStatus.delivered.color == .green)
        XCTAssertTrue(OrderStatus.cancelled.color == .red)
    }
    
    // MARK: - Payment Method Tests
    
    func test_CreditCardDisplayName() {
        let payment = PaymentMethod(
            type: .creditCard,
            last4: "4242",
            cardBrand: "Visa",
            isDefault: false
        )
        
        XCTAssertEqual(payment.displayName, "Visa •••• 4242")
    }
    
    func test_ApplePayDisplayName() {
        let payment = PaymentMethod(type: .applePay, isDefault: false)
        XCTAssertEqual(payment.displayName, "Apple Pay")
    }
    
    func test_CashOnDeliveryDisplayName() {
        let payment = PaymentMethod(type: .cash, isDefault: false)
        XCTAssertEqual(payment.displayName, "Cash on Delivery")
    }
}
