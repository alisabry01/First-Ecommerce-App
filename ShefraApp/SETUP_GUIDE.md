# Shefra iOS App - Setup Guide

## Quick Start with Xcode

Since all the Swift files are ready, you have two options to run the app:

### Option 1: Create Xcode Project (Recommended)

1. **Open Xcode**
2. **Create New Project**
   - File → New → Project
   - Choose "iOS" → "App"
   - Click "Next"

3. **Configure Project**
   - Product Name: `Shefra`
   - Team: (select your development team)
   - Organization Identifier: `com.yourname.shefra`
   - Interface: **SwiftUI**
   - Language: **Swift**
   - Click "Next"

4. **Choose Location**
   - Save anywhere you like
   - Click "Create"

5. **Add Files to Project**
   - Delete the default `ContentView.swift` and `ShefraApp.swift` that Xcode created
   - In Finder, navigate to: `/Users/appleworld/Documents/study/studyProjects/ShefraApp`
   - Drag and drop ALL folders and files from `ShefraApp` into your Xcode project
   - Make sure "Copy items if needed" is **checked**
   - Make sure "Create groups" is selected
   - Click "Finish"

6. **Set Deployment Target**
   - Select your project in the navigator
   - Under "General" → "Deployment Info"
   - Set "Minimum Deployments" to **iOS 16.0**

7. **Run the App**
   - Select a simulator (iPhone 14 Pro or newer recommended)
   - Click the "Run" button (▶) or press `Cmd + R`

### Option 2: Use Swift Package

If you prefer to test individual components, you can create a Swift Playground or Package.

## File Structure

Your Xcode project should have this structure:

```
Shefra/
├── ShefraApp.swift                 # ✅ App entry point
├── Models/
│   └── Models.swift                # ✅ All data models
├── Services/
│   ├── AuthManager.swift           # ✅ Authentication
│   ├── CartManager.swift           # ✅ Shopping cart
│   └── MockDataService.swift      # ✅ Mock data
├── Theme/
│   └── DesignSystem.swift          # ✅ Design tokens
├── Components/
│   └── Components.swift            # ✅ Reusable components
└── Views/
    ├── Auth/
    │   ├── LoginView.swift         # ✅ Login screen
    │   └── RegisterView.swift      # ✅ Registration
    ├── Home/
    │   └── HomeView.swift          # ✅ Home screen
    ├── Search/
    │   └── SearchView.swift        # ✅ Search
    ├── Products/
    │   ├── ProductListView.swift   # ✅ Product list
    │   └── ProductDetailView.swift # ✅ Product details
    ├── Cart/
    │   └── CartView.swift          # ✅ Shopping cart
    ├── Checkout/
    │   └── CheckoutView.swift      # ✅ Checkout
    ├── Vendors/
    │   ├── VendorListView.swift    # ✅ Vendor list
    │   ├── VendorDetailView.swift  # ✅ Vendor details
    │   └── VendorDashboardView.swift # ✅ Seller dashboard
    ├── Orders/
    │   ├── OrdersView.swift        # ✅ Order history
    │   └── OrderDetailView.swift   # ✅ Order tracking
    ├── Reviews/
    │   ├── ReviewsView.swift       # ✅ Reviews list
    │   └── WriteReviewView.swift   # ✅ Write review
    └── Profile/
        └── ProfileView.swift       # ✅ User profile
```

## Testing the App

### 1. Login
- Use **any email and password** to log in
- Example: `test@example.com` / `password`

### 2. Browse Products
- Navigate through categories on home screen
- View featured products
- Search for products

### 3. Shopping Cart
- Add products to cart
- Adjust quantities
- View price summary

### 4. Checkout
- Select delivery address
- Choose payment method
- Place order

### 5. Track Orders
- View order history in "Orders" tab
- See detailed tracking timeline

### 6. Leave Reviews
- Open a product
- Click "See All" reviews
- Write a review

### 7. Vendor Dashboard
- Go to Profile → Vendor Dashboard
- View sales stats and analytics

## Troubleshooting

### Build Errors

If you get build errors:

1. **Check iOS Deployment Target**
   - Must be iOS 16.0 or higher

2. **Clean Build Folder**
   - Product → Clean Build Folder (Shift + Cmd + K)

3. **Restart Xcode**
   - Sometimes Xcode needs a restart

### Common Issues

**"Cannot find type X in scope"**
- Make sure all files are added to the project target
- Check that files are in the correct folders

**"Module compiled with Swift X expected Swift Y"**
- Clean build folder
- Delete derived data
- Rebuild project

## Next Steps

After testing the app:

1. **Customize Design**
   - Edit `DesignSystem.swift` to change colors
   - Modify component styles in `Components.swift`

2. **Add Real Backend**
   - Replace `MockDataService` with actual API calls
   - Integrate with your backend

3. **Add Payment Processing**
   - Integrate Stripe or PayPal SDK
   - Replace mock payment with real processing

4. **Add Images**
   - Replace emoji placeholders with real product images
   - Use AsyncImage for network images

5. **Enhance Features**
   - Add push notifications
   - Implement favorites/wishlist
   - Add promo codes
   - Enable photo uploads for reviews

## Support

If you encounter any issues:
1. Check this guide again
2. Verify all files are properly imported
3. Ensure iOS deployment target is set correctly
4. Clean and rebuild the project

Enjoy building with Shefra! 🛒✨
