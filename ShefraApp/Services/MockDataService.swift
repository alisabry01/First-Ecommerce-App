//
//  MockDataService.swift
//  Shefra
//
//  Mock data service for demonstration
//

import Foundation

class MockDataService {
    static let shared = MockDataService()
    
    private init() {}
    
    // MARK: - Categories
    let categories: [Category] = [
        Category(name: "Fruits", icon: "🍎", color: "FF6B6B"),
        Category(name: "Vegetables", icon: "🥬", color: "4ECDC4"),
        Category(name: "Dairy", icon: "🥛", color: "FFE66D"),
        Category(name: "Meat", icon: "🥩", color: "F38181"),
        Category(name: "Bakery", icon: "🍞", color: "AA96DA"),
        Category(name: "Snacks", icon: "🍿", color: "FCBAD3"),
        Category(name: "Beverages", icon: "🧃", color: "A8E6CF"),
        Category(name: "Frozen", icon: "❄️", color: "95E1D3")
    ]
    
    // MARK: - Vendors
    let vendors: [Vendor] = [
        Vendor(
            name: "Fresh Farm Market",
            description: "Organic fruits and vegetables directly from local farms",
            logo: "leaf.fill",
            banner: "photo.fill",
            rating: 4.8,
            reviewCount: 1250,
            categories: ["Fruits", "Vegetables"],
            deliveryTime: "20-30 min",
            minimumOrder: 10.0,
            deliveryFee: 2.99
        ),
        Vendor(
            name: "Daily Dairy",
            description: "Fresh milk, cheese, and dairy products",
            logo: "drop.fill",
            banner: "photo.fill",
            rating: 4.6,
            reviewCount: 890,
            categories: ["Dairy"],
            deliveryTime: "25-35 min",
            minimumOrder: 15.0,
            deliveryFee: 3.99
        ),
        Vendor(
            name: "Green Grocer",
            description: "Complete grocery store with everything you need",
            logo: "cart.fill",
            banner: "photo.fill",
            rating: 4.7,
            reviewCount: 2100,
            categories: ["Fruits", "Vegetables", "Snacks", "Beverages"],
            deliveryTime: "30-40 min",
            minimumOrder: 20.0,
            deliveryFee: 4.99
        ),
        Vendor(
            name: "Butcher's Choice",
            description: "Premium quality meats and seafood",
            logo: "flame.fill",
            banner: "photo.fill",
            rating: 4.9,
            reviewCount: 670,
            categories: ["Meat"],
            deliveryTime: "35-45 min",
            minimumOrder: 25.0,
            deliveryFee: 5.99
        )
    ]
    
    // MARK: - Products
    let products: [Product] = [
        // Fruits
        Product(
            name: "Organic Apples",
            description: "Fresh, crispy organic apples from local farms. Perfect for snacking or baking.",
            price: 4.99,
            images: ["🍎"],
            category: "Fruits",
            vendorId: "1",
            vendorName: "Fresh Farm Market",
            unit: "lb",
            stock: 50,
            rating: 4.8,
            reviewCount: 124,
            isFeatured: true,
            discount: 10
        ),
        Product(
            name: "Bananas",
            description: "Sweet and ripe bananas, rich in potassium",
            price: 2.99,
            images: ["🍌"],
            category: "Fruits",
            vendorId: "1",
            vendorName: "Fresh Farm Market",
            unit: "bunch",
            stock: 100,
            rating: 4.6,
            reviewCount: 89
        ),
        Product(
            name: "Strawberries",
            description: "Sweet and juicy organic strawberries",
            price: 5.99,
            images: ["🍓"],
            category: "Fruits",
            vendorId: "1",
            vendorName: "Fresh Farm Market",
            unit: "lb",
            stock: 30,
            rating: 4.9,
            reviewCount: 156,
            isFeatured: true,
            discount: 15
        ),
        Product(
            name: "Watermelon",
            description: "Large, sweet watermelon perfect for summer",
            price: 8.99,
            images: ["🍉"],
            category: "Fruits",
            vendorId: "3",
            vendorName: "Green Grocer",
            unit: "piece",
            stock: 20,
            rating: 4.7,
            reviewCount: 45
        ),
        
        // Vegetables
        Product(
            name: "Romaine Lettuce",
            description: "Fresh, crisp romaine lettuce for salads",
            price: 3.49,
            images: ["🥬"],
            category: "Vegetables",
            vendorId: "1",
            vendorName: "Fresh Farm Market",
            unit: "head",
            stock: 60,
            rating: 4.5,
            reviewCount: 67
        ),
        Product(
            name: "Tomatoes",
            description: "Ripe, juicy tomatoes perfect for cooking",
            price: 3.99,
            images: ["🍅"],
            category: "Vegetables",
            vendorId: "3",
            vendorName: "Green Grocer",
            unit: "lb",
            stock: 80,
            rating: 4.6,
            reviewCount: 93,
            isFeatured: true
        ),
        Product(
            name: "Carrots",
            description: "Fresh organic carrots, great for snacking",
            price: 2.49,
            images: ["🥕"],
            category: "Vegetables",
            vendorId: "1",
            vendorName: "Fresh Farm Market",
            unit: "lb",
            stock: 90,
            rating: 4.7,
            reviewCount: 78
        ),
        Product(
            name: "Broccoli",
            description: "Fresh green broccoli, packed with nutrients",
            price: 3.99,
            images: ["🥦"],
            category: "Vegetables",
            vendorId: "3",
            vendorName: "Green Grocer",
            unit: "lb",
            stock: 45,
            rating: 4.4,
            reviewCount: 52,
            discount: 20
        ),
        
        // Dairy
        Product(
            name: "Whole Milk",
            description: "Fresh whole milk from local dairy farms",
            price: 4.49,
            images: ["🥛"],
            category: "Dairy",
            vendorId: "2",
            vendorName: "Daily Dairy",
            unit: "gallon",
            stock: 100,
            rating: 4.8,
            reviewCount: 234,
            isFeatured: true
        ),
        Product(
            name: "Cheddar Cheese",
            description: "Sharp cheddar cheese, aged to perfection",
            price: 6.99,
            images: ["🧀"],
            category: "Dairy",
            vendorId: "2",
            vendorName: "Daily Dairy",
            unit: "lb",
            stock: 40,
            rating: 4.9,
            reviewCount: 167
        ),
        
        // Meat
        Product(
            name: "Chicken Breast",
            description: "Fresh, boneless chicken breast",
            price: 8.99,
            images: ["🍗"],
            category: "Meat",
            vendorId: "4",
            vendorName: "Butcher's Choice",
            unit: "lb",
            stock: 50,
            rating: 4.8,
            reviewCount: 145,
            isFeatured: true
        ),
        Product(
            name: "Ground Beef",
            description: "Premium lean ground beef, 90/10",
            price: 9.99,
            images: ["🥩"],
            category: "Meat",
            vendorId: "4",
            vendorName: "Butcher's Choice",
            unit: "lb",
            stock: 60,
            rating: 4.9,
            reviewCount: 189
        ),
        
        // Bakery
        Product(
            name: "Whole Wheat Bread",
            description: "Fresh baked whole wheat bread",
            price: 3.99,
            images: ["🍞"],
            category: "Bakery",
            vendorId: "3",
            vendorName: "Green Grocer",
            unit: "loaf",
            stock: 30,
            rating: 4.6,
            reviewCount: 87
        ),
        
        // Snacks
        Product(
            name: "Potato Chips",
            description: "Crispy potato chips, lightly salted",
            price: 2.99,
            images: ["🥔"],
            category: "Snacks",
            vendorId: "3",
            vendorName: "Green Grocer",
            unit: "bag",
            stock: 100,
            rating: 4.5,
            reviewCount: 234,
            discount: 25
        ),
        
        // Beverages
        Product(
            name: "Orange Juice",
            description: "Fresh squeezed orange juice",
            price: 5.99,
            images: ["🧃"],
            category: "Beverages",
            vendorId: "3",
            vendorName: "Green Grocer",
            unit: "bottle",
            stock: 50,
            rating: 4.7,
            reviewCount: 145,
            isFeatured: true
        )
    ]
    
    // MARK: - Payment Methods
    let paymentMethods: [PaymentMethod] = [
        PaymentMethod(
            type: .creditCard,
            last4: "4242",
            cardBrand: "Visa",
            isDefault: true
        ),
        PaymentMethod(
            type: .applePay,
            isDefault: false
        ),
        PaymentMethod(
            type: .cash,
            isDefault: false
        )
    ]
    
    // MARK: - Reviews
    func getReviews(for productId: String) -> [Review] {
        [
            Review(
                productId: productId,
                userId: "user1",
                userName: "Sarah Johnson",
                rating: 5.0,
                title: "Excellent quality!",
                comment: "The product arrived fresh and exactly as described. Very satisfied with my purchase.",
                createdAt: Date().addingTimeInterval(-86400 * 2),
                helpfulCount: 12
            ),
            Review(
                productId: productId,
                userId: "user2",
                userName: "Mike Chen",
                rating: 4.0,
                title: "Good value",
                comment: "Good quality for the price. Would buy again.",
                createdAt: Date().addingTimeInterval(-86400 * 5),
                helpfulCount: 8
            ),
            Review(
                productId: productId,
                userId: "user3",
                userName: "Emily Davis",
                rating: 5.0,
                title: "Perfect!",
                comment: "Absolutely love this! Fresh and delicious.",
                createdAt: Date().addingTimeInterval(-86400 * 7),
                helpfulCount: 15
            )
        ]
    }
    
    // MARK: - Helper Methods
    func getProducts(for category: String) -> [Product] {
        products.filter { $0.category == category }
    }
    
    func getProductsv(for vendorId: String) -> [Product] {
        products.filter { $0.vendorId == vendorId }
    }
    
    func getFeaturedProducts() -> [Product] {
        products.filter { $0.isFeatured }
    }
    
    func searchProducts(query: String) -> [Product] {
        if query.isEmpty {
            return products
        }
        return products.filter {
            $0.name.localizedCaseInsensitiveContains(query) ||
            $0.description.localizedCaseInsensitiveContains(query) ||
            $0.category.localizedCaseInsensitiveContains(query)
        }
    }
    
    func getVendor(by id: String) -> Vendor? {
        vendors.first { $0.id == id }
    }
}
