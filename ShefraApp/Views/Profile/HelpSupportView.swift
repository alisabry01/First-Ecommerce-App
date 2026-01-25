//
//  HelpSupportView.swift
//  Shefra
//
//  Help and support view
//

import SwiftUI

struct HelpSupportView: View {
    @State private var selectedCategory: HelpCategory?
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    // Search
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.textSecondary)
                        Text("Search help articles")
                            .foregroundColor(.textTertiary)
                        Spacer()
                    }
                    .padding()
                    .background(Color.surfaceBackground)
                    .cornerRadius(AppRadius.md)
                    
                    // Quick Actions
                    VStack(spacing: 16) {
                        Text("Quick Actions")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.textPrimary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        HStack(spacing: 12) {
                            QuickActionButton(icon: "phone.fill", title: "Call Us")
                            QuickActionButton(icon: "message.fill", title: "Chat")
                            QuickActionButton(icon: "envelope.fill", title: "Email")
                        }
                    }
                    
                    // Help Categories
                    VStack(spacing: 12) {
                        Text("Browse Help Topics")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.textPrimary)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        VStack(spacing: 8) {
                            ForEach(HelpCategory.allCases, id: \.self) { category in
                                HelpCategoryRow(category: category) {
                                    selectedCategory = category
                                }
                            }
                        }
                    }
                    
                    Spacer()
                }
                .padding()
            }
        }
        .navigationTitle("Help & Support")
        .sheet(item: $selectedCategory) { category in
            HelpCategoryView(category: category)
        }
    }
}

struct QuickActionButton: View {
    let icon: String
    let title: String
    
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 32))
                .foregroundColor(.primary)
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.textPrimary)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 100)
        .background(Color.cardBackground)
        .cornerRadius(AppRadius.md)
    }
}

struct HelpCategoryRow: View {
    let category: HelpCategory
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            HStack {
                Image(systemName: category.icon)
                    .font(.system(size: 20))
                    .foregroundColor(.primary)
                    .frame(width: 32)
                
                Text(category.title)
                    .font(.system(size: 16))
                    .foregroundColor(.textPrimary)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14))
                    .foregroundColor(.textTertiary)
            }
            .padding()
            .background(Color.cardBackground)
            .cornerRadius(AppRadius.md)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

enum HelpCategory: CaseIterable, Identifiable {
    case orders
    case payments
    case account
    case delivery
    case returns
    case other
    
    var id: String { title }
    
    var icon: String {
        switch self {
        case .orders: return "bag.fill"
        case .payments: return "creditcard.fill"
        case .account: return "person.fill"
        case .delivery: return "truck.fill"
        case .returns: return "arrow.uturn.backward.circle.fill"
        case .other: return "questionmark.circle.fill"
        }
    }
    
    var title: String {
        switch self {
        case .orders: return "Orders & Delivery"
        case .payments: return "Payments & Refunds"
        case .account: return "Account Settings"
        case .delivery: return "Delivery Issues"
        case .returns: return "Returns & Cancellations"
        case .other: return "Other"
        }
    }
}

struct HelpCategoryView: View {
    @Environment(\.dismiss) var dismiss
    let category: HelpCategory
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                VStack(spacing: 24) {
                    Text(category.title)
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.textPrimary)
                    
                    EmptyStateView(
                        icon: category.icon,
                        title: "Coming Soon",
                        message: "Help articles for \(category.title.lowercased()) will be available soon"
                    )
                }
                .padding()
            }
            .navigationTitle(category.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}

