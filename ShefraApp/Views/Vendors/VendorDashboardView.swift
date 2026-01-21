//
//  VendorDashboardView.swift
//  Shefra
//
//  Vendor/seller dashboard
//

import SwiftUI

struct VendorDashboardView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            VStack(spacing: 20) {
                // Stats
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        StatCard(title: "Today's Sales", value: "$1,234", icon: "dollarsign.circle.fill", color: .success)
                        StatCard(title: "Active Orders", value: "12", icon: "bag.fill", color: .info)
                        StatCard(title: "Products", value: "45", icon: "cube.box.fill", color: .accent)
                        StatCard(title: "Rating", value: "4.8", icon: "star.fill", color: .warning)
                    }
                    .padding(.horizontal)
                }
                
                Picker("View", selection: $selectedTab) {
                    Text("Orders").tag(0)
                    Text("Products").tag(1)
                    Text("Analytics").tag(2)
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding(.horizontal)
                
                TabView(selection: $selectedTab) {
                    VendorOrdersTab()
                        .tag(0)
                    
                    VendorProductsTab()
                        .tag(1)
                    
                    VendorAnalyticsTab()
                        .tag(2)
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            }
            .padding(.top)
        }
        .navigationTitle("Vendor Dashboard")
    }
}

// MARK: - Stat Card
struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: icon)
                    .font(.system(size: 24))
                    .foregroundColor(color)
                Spacer()
            }
            
            Text(value)
                .font(.system(size: 28, weight: .bold))
                .foregroundColor(.textPrimary)
            
            Text(title)
                .font(.system(size: 13))
                .foregroundColor(.textSecondary)
        }
        .padding()
        .frame(width: 150)
        .background(Color.cardBackground)
        .cornerRadius(AppRadius.md)
        .shadow(color: Color.black.opacity(0.05), radius: 4, y: 2)
    }
}

// MARK: - Vendor Orders Tab
struct VendorOrdersTab: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                ForEach(0..<5) { _ in
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("Order #12345")
                                .font(.system(size: 16, weight: .semibold))
                            Spacer()
                            OrderStatusBadge(status: .preparing)
                        }
                        
                        Text("3 items • $45.99")
                            .font(.system(size: 14))
                            .foregroundColor(.textSecondary)
                    }
                    .padding()
                    .background(Color.cardBackground)
                    .cornerRadius(AppRadius.md)
                }
            }
            .padding()
        }
    }
}

// MARK: - Vendor Products Tab
struct VendorProductsTab: View {
    var body: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                ForEach(MockDataService.shared.products.prefix(6)) { product in
                    VStack {
                        ProductCard(product: product) {}
                    }
                }
            }
            .padding()
        }
    }
}

// MARK: - Vendor Analytics Tab
struct VendorAnalyticsTab: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Sales This Week")
                        .font(.system(size: 18, weight: .semibold))
                    
                    VStack(spacing: 8) {
                        ForEach(["Mon": 150, "Tue": 200, "Wed": 180, "Thu": 220, "Fri": 300, "Sat": 350, "Sun": 280].sorted(by: { $0.key < $1.key }), id: \.key) { day, amount in
                            HStack {
                                Text(day)
                                    .frame(width: 40, alignment: .leading)
                                    .foregroundColor(.textSecondary)
                                
                                GeometryReader { geometry in
                                    RoundedRectangle(cornerRadius: 4)
                                        .fill(Color.primary)
                                        .frame(width: CGFloat(amount) / 350 * (geometry.size.width - 60))
                                }
                                .frame(height: 20)
                                
                                Text("$\(amount)")
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundColor(.textPrimary)
                                    .frame(width: 50, alignment: .trailing)
                            }
                        }
                    }
                }
                .padding()
                .background(Color.cardBackground)
                .cornerRadius(AppRadius.md)
            }
            .padding()
        }
    }
}
