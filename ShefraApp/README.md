# Shefra - Grocery Marketplace iOS App

A modern, full-featured grocery/food marketplace iOS app built with SwiftUI.

## Features

✅ **User Authentication** - Login and registration with profile management
✅ **Product Browsing & Search** - Browse by category, search products, view details
✅ **Shopping Cart** - Add/remove items, adjust quantities, price calculations
✅ **Checkout Flow** - Address selection, payment method, order placement
✅ **Vendor Management** - Browse vendors, view vendor products, vendor dashboard
✅ **Order Tracking** - Real-time order status updates and delivery tracking
✅ **Reviews & Ratings** - Read and write product reviews
✅ **Payment Integration** - Multiple payment methods (demo UI)

## Requirements

- iOS 16.0+
- Xcode 14.0+
- Swift 5.7+

## Installation

### Option 1: Open in Xcode directly
1. Open `ShefraApp` folder in Xcode
2. Select the `ShefraApp.swift` file as the app entry point
3. Build and run on simulator or device

### Option 2: Create Xcode Project
1. Open Xcode
2. Create a new iOS App project
3. Name it "Shefra"
4. Choose SwiftUI for interface
5. Copy all files from the `ShefraApp` folder to your project
6. Build and run

## Project Structure

```
ShefraApp/
├── ShefraApp.swift           # Main app entry point
├── Models/
│   └── Models.swift          # Data models
├── Services/
│   ├── AuthManager.swift     # Authentication service
│   ├── CartManager.swift     # Shopping cart management
│   └── MockDataService.swift # Mock data provider
├── Theme/
│   └── DesignSystem.swift    # Design tokens and styling
├── Components/
│   └── Components.swift      # Reusable UI components
└── Views/
    ├── Auth/                 # Login & Registration
    ├── Home/                 # Home screen
    ├── Search/               # Search functionality
    ├── Products/             # Product browsing
    ├── Cart/                 # Shopping cart
    ├── Checkout/             # Checkout flow
    ├── Vendors/              # Vendor management
    ├── Orders/               # Order tracking
    ├── Reviews/              # Reviews & ratings
    └── Profile/              # User profile
```

## Demo Credentials

Use any email and password to log in. The app uses mock data for demonstration purposes.

## Screenshots

The app features:
- 🏠 Beautiful home screen with categories and featured products
- 🔍 Powerful search with real-time results
- 🛒 Intuitive shopping cart with quantity controls
- 📦 Complete checkout flow with address and payment selection
- 🚚 Real-time order tracking with status timeline
- ⭐ Product reviews and ratings
- 👤 User profile management

## Design

The app uses a modern, vibrant design with:
- Emerald green primary color (#10B981)
- Clean card-based layouts
- Smooth animations and transitions
- Responsive layouts
- Professional typography

## Tech Stack

- **Framework**: SwiftUI
- **Architecture**: MVVM
- **State Management**: ObservableObject & @EnvironmentObject
- **Data**: Mock data service (ready for API integration)

## Future Enhancements

- Real backend API integration
- Actual payment processing (Stripe, PayPal)
- Push notifications
- Image uploads for reviews
- Real-time delivery tracking
- Core Data for offline storage
- User favorites/wishlist
- Promo codes and discounts

## License

This is a demo project created for educational purposes.

## Author

Created with ❤️ using SwiftUI
