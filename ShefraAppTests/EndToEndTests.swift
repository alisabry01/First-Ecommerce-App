//
//  EndToEndTests.swift
//  ShefraAppTests
//
//  End-to-end UI tests for ShefraApp
//

import XCTest

final class EndToEndTests: XCTestCase {
    
    var app: XCUIApplication!
    
    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launchArguments = ["--uitesting"]
        app.launch()
    }
    
    override func tearDownWithError() throws {
        app = nil
    }
    
    // MARK: - Authentication Tests
    
    func test_TC001_LoginWithValidCredentials() {
        // Enter email
        let emailField = app.textFields["Email"]
        XCTAssertTrue(emailField.waitForExistence(timeout: 5))
        emailField.tap()
        emailField.typeText("test@example.com")
        
        // Enter password
        let passwordField = app.secureTextFields["Password"]
        passwordField.tap()
        passwordField.typeText("password123")
        
        // Tap sign in
        let signInButton = app.buttons["Sign In"]
        XCTAssertTrue(signInButton.isEnabled)
        signInButton.tap()
        
        // Verify home screen appears
        XCTAssertTrue(app.staticTexts["Good Day!"].waitForExistence(timeout: 5))
    }
    
    func test_TC002_LoginWithEmptyFields() {
        // Try to sign in without entering credentials
        let signInButton = app.buttons["Sign In"]
        XCTAssertTrue(signInButton.waitForExistence(timeout: 5))
        XCTAssertFalse(signInButton.isEnabled)
    }
    
    func test_TC005_LogoutFromProfile() {
        // First login
        test_TC001_LoginWithValidCredentials()
        
        // Navigate to profile tab
        app.tabBars.buttons["Profile"].tap()
        
        // Tap logout
        let logoutButton = app.buttons["Logout"]
        XCTAssertTrue(logoutButton.waitForExistence(timeout: 3))
        logoutButton.tap()
        
        // Verify back to login screen
        XCTAssertTrue(app.textFields["Email"].waitForExistence(timeout: 5))
    }
    
    // MARK: - Home & Browsing Tests
    
    func test_TC006_ViewHomeScreen() {
        test_TC001_LoginWithValidCredentials()
        
        // Verify home screen elements exist
        XCTAssertTrue(app.staticTexts["Good Day!"].exists)
        XCTAssertTrue(app.staticTexts["Shefra Market"].exists)
        XCTAssertTrue(app.staticTexts["Categories"].exists)
        XCTAssertTrue(app.staticTexts["Featured Deals"].exists)
        XCTAssertTrue(app.staticTexts["Popular Stores"].exists)
    }
    
    func test_TC009_TapProductCardToViewDetails() {
        test_TC001_LoginWithValidCredentials()
        
        // Tap first product card
        let firstProduct = app.images.firstMatch
        if firstProduct.exists {
            firstProduct.tap()
            
            // Verify product detail view
            XCTAssertTrue(app.staticTexts["Description"].waitForExistence(timeout: 3))
        }
    }
    
    // MARK: - Search Tests
    
    func test_TC011_OpenSearchFromHome() {
        test_TC001_LoginWithValidCredentials()
        
        // Tap search bar
        let searchBar = app.buttons.containing(NSPredicate(format: "label CONTAINS[c] 'Search'")).firstMatch
        if searchBar.exists {
            searchBar.tap()
            
            // Verify search screen
            XCTAssertTrue(app.staticTexts["Search"].waitForExistence(timeout: 3))
        }
    }
    
    func test_TC012_SearchExistingProduct() {
        test_TC011_OpenSearchFromHome()
        
        // Enter search query
        let searchField = app.textFields.element(boundBy: 0)
        searchField.tap()
        searchField.typeText("Apple")
        
        // Wait for results
        let expectation = XCTNSPredicateExpectation(
            predicate: NSPredicate(format: "exists == 1"),
            object: app.images.firstMatch
        )
        wait(for: [expectation], timeout: 3)
    }
    
    // MARK: - Cart Tests
    
    func test_TC018_AddSingleItemToCart() {
        test_TC001_LoginWithValidCredentials()
        
        // Add first item from home
        let addToCartButton = app.buttons["plus.circle.fill"].firstMatch
        if addToCartButton.exists {
            let initialCount = getCartBadgeCount()
            addToCartButton.tap()
            
            // Verify cart badge incremented
            let newCount = getCartBadgeCount()
            XCTAssertEqual(newCount, initialCount + 1)
        }
    }
    
    func test_TC026_VerifyPriceCalculations() {
        // Add items to cart first
        test_TC018_AddSingleItemToCart()
        
        // Navigate to cart
        app.tabBars.buttons["Cart"].tap()
        
        // Verify price sections exist
        XCTAssertTrue(app.staticTexts["Subtotal"].exists)
        XCTAssertTrue(app.staticTexts["Delivery Fee"].exists)
        XCTAssertTrue(app.staticTexts["Tax"].exists)
        XCTAssertTrue(app.staticTexts["Total"].exists)
    }
    
    func test_TC027_ViewEmptyCartState() {
        test_TC001_LoginWithValidCredentials()
        
        // Navigate to cart
        app.tabBars.buttons["Cart"].tap()
        
        // Verify empty cart state
        XCTAssertTrue(app.staticTexts["Your Cart is Empty"].waitForExistence(timeout: 3))
    }
    
    // MARK: - Checkout Tests
    
    func test_TC029_SelectDeliveryAddress() {
        // Setup cart with item
        test_TC018_AddSingleItemToCart()
        app.tabBars.buttons["Cart"].tap()
        app.buttons["Proceed to Checkout"].tap()
        
        // Verify address selection exists
        XCTAssertTrue(app.staticTexts["Delivery Address"].waitForExistence(timeout: 3))
        XCTAssertTrue(app.buttons["Home"].exists || app.buttons["Work"].exists)
    }
    
    func test_TC031_PlaceOrderWithValidSelections() {
        test_TC029_SelectDeliveryAddress()
        
        // Select first address
        let firstAddress = app.buttons.firstMatch
        if firstAddress.exists {
            firstAddress.tap()
        }
        
        // Select payment method
        let paymentMethod = app.images["creditcard.fill"]
        if paymentMethod.exists {
            paymentMethod.tap()
        }
        
        // Place order
        let placeOrderButton = app.buttons["Place Order"]
        if placeOrderButton.exists && placeOrderButton.isEnabled {
            placeOrderButton.tap()
            
            // Verify order confirmation
            XCTAssertTrue(app.staticTexts["Order Placed!"].waitForExistence(timeout: 5))
        }
    }
    
    // MARK: - Order Tests
    
    func test_TC036_ViewOrderHistory() {
        test_TC001_LoginWithValidCredentials()
        
        // Navigate to orders
        app.tabBars.buttons["Orders"].tap()
        
        // Verify orders screen
        XCTAssertTrue(app.staticTexts["My Orders"].waitForExistence(timeout: 3))
    }
    
    func test_TC037_TapOrderToViewDetails() {
        test_TC036_ViewOrderHistory()
        
        // Tap first order
        let firstOrder = app.cells.firstMatch
        if firstOrder.exists {
            firstOrder.tap()
            
            // Verify order details
            XCTAssertTrue(app.staticTexts["Order #"].waitForExistence(timeout: 3))
        }
    }
    
    // MARK: - Profile Tests
    
    func test_TC050_ViewUserProfile() {
        test_TC001_LoginWithValidCredentials()
        
        // Navigate to profile
        app.tabBars.buttons["Profile"].tap()
        
        // Verify profile information
        XCTAssertTrue(app.staticTexts["John Doe"].waitForExistence(timeout: 3))
        XCTAssertTrue(app.staticTexts["test@example.com"].exists)
    }
    
    func test_TC054_TapMenuItems() {
        test_TC050_ViewUserProfile()
        
        // Test Favorites
        app.buttons["Favorites"].tap()
        app.navigationBars.buttons.firstMatch.tap()
        
        // Test Addresses
        app.buttons["Addresses"].tap()
        app.navigationBars.buttons.firstMatch.tap()
        
        // Test Payment Methods
        app.buttons["Payment Methods"].tap()
        app.navigationBars.buttons.firstMatch.tap()
    }
    
    // MARK: - Navigation Tests
    
    func test_TC055_SwitchBetweenTabs() {
        test_TC001_LoginWithValidCredentials()
        
        // Test all tabs
        app.tabBars.buttons["Home"].tap()
        XCTAssertTrue(app.staticTexts["Good Day!"].exists)
        
        app.tabBars.buttons["Browse"].tap()
        XCTAssertTrue(app.staticTexts["All Products"].exists)
        
        app.tabBars.buttons["Cart"].tap()
        XCTAssertTrue(app.staticTexts["Cart"].exists)
        
        app.tabBars.buttons["Orders"].tap()
        XCTAssertTrue(app.staticTexts["My Orders"].exists)
        
        app.tabBars.buttons["Profile"].tap()
        XCTAssertTrue(app.staticTexts["Profile"].exists)
    }
    
    // MARK: - Helper Methods
    
    private func getCartBadgeCount() -> Int {
        let cartButton = app.tabBars.buttons["Cart"]
        if cartButton.exists {
            let badge = cartButton.otherElements["Badge"]
            if badge.exists, let badgeText = badge.label as String? {
                return Int(badgeText) ?? 0
            }
        }
        return 0
    }
}
