//
//  ShefraAppTests.swift
//  ShefraAppTests
//
//  Main test file
//

import XCTest
@testable import Shefra

final class ShefraAppTests: XCTestCase {
    
    override func setUpWithError() throws {
        // Reset state before each test
        CartManager.shared.clearCart()
        AuthManager.shared.logout()
    }
    
    override func tearDownWithError() throws {
        // Clean up after each test
    }
    
    func testExample() throws {
        XCTAssertTrue(true)
    }
}
