//
//  ReviewsView.swift
//  Shefra
//
//  Product reviews list
//

import SwiftUI

struct ReviewsView: View {
    @Environment(\.dismiss) var dismiss
    let product: Product
    @State private var showWriteReview = false
    
    var reviews: [Review] {
        MockDataService.shared.getReviews(for: product.id)
    }
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        // Rating Summary
                        VStack(spacing: 16) {
                            Text(String(format: "%.1f", product.rating))
                                .font(.system(size: 56, weight: .bold))
                                .foregroundColor(.textPrimary)
                            
                            StarRating(rating: product.rating, size: 24)
                            
                            Text("\(product.reviewCount) reviews")
                                .font(.system(size: 15))
                                .foregroundColor(.textSecondary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.cardBackground)
                        .cornerRadius(AppRadius.md)
                        
                        // Reviews List
                        VStack(spacing: 16) {
                            ForEach(reviews) { review in
                                ReviewDetailCard(review: review)
                            }
                        }
                    }
                    .padding()
                    .padding(.bottom, 100)
                }
                
                // Write Review Button
                VStack {
                    Spacer()
                    
                    Button(action: { showWriteReview = true }) {
                        Text("Write a Review")
                            .primaryButton()
                    }
                    .padding()
                    .background(
                        Color.cardBackground
                            .shadow(color: Color.black.opacity(0.1), radius: 8, y: -4)
                    )
                }
                .ignoresSafeArea(edges: .bottom)
            }
            .navigationTitle("Reviews")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
            .sheet(isPresented: $showWriteReview) {
                WriteReviewView(product: product)
            }
        }
    }
}

// MARK: - Review Detail Card
struct ReviewDetailCard: View {
    let review: Review
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                Image(systemName: "person.circle.fill")
                    .font(.system(size: 40))
                    .foregroundColor(.textTertiary)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(review.userName)
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.textPrimary)
                    
                    HStack(spacing: 8) {
                        StarRating(rating: review.rating, size: 12)
                        
                        Text(review.createdAt, style: .date)
                            .font(.system(size: 12))
                            .foregroundColor(.textTertiary)
                    }
                }
                
                Spacer()
            }
            
            if !review.title.isEmpty {
                Text(review.title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.textPrimary)
            }
            
            Text(review.comment)
                .font(.system(size: 15))
                .foregroundColor(.textSecondary)
                .lineSpacing(4)
            
            if review.helpfulCount > 0 {
                HStack(spacing: 8) {
                    Image(systemName: "hand.thumbsup")
                        .font(.system(size: 12))
                    Text("\(review.helpfulCount) people found this helpful")
                        .font(.system(size: 13))
                }
                .foregroundColor(.textSecondary)
            }
        }
        .padding()
        .background(Color.cardBackground)
        .cornerRadius(AppRadius.md)
        .shadow(color: Color.black.opacity(0.05), radius: 4, y: 2)
    }
}
