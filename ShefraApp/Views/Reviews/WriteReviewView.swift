//
//  WriteReviewView.swift
//  Shefra
//
//  Write a product review
//

import SwiftUI

struct WriteReviewView: View {
    @Environment(\.dismiss) var dismiss
    let product: Product
    
    @State private var rating: Double = 0
    @State private var title = ""
    @State private var comment = ""
    @State private var isSubmitting = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        // Product Info
                        HStack(spacing: 12) {
                            Text(product.images.first ?? "📦")
                                .font(.system(size: 50))
                                .frame(width: 60, height: 60)
                                .background(Color.surfaceBackground)
                                .cornerRadius(AppRadius.sm)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(product.name)
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.textPrimary)
                                
                                Text(product.vendorName)
                                    .font(.system(size: 14))
                                    .foregroundColor(.textSecondary)
                            }
                        }
                        .padding()
                        .background(Color.cardBackground)
                        .cornerRadius(AppRadius.md)
                        
                        // Rating
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Your Rating")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.textPrimary)
                            
                            HStack(spacing: 12) {
                                ForEach(1...5, id: \.self) { index in
                                    Button(action: {
                                        rating = Double(index)
                                    }) {
                                        Image(systemName: Double(index) <= rating ? "star.fill" : "star")
                                            .font(.system(size: 32))
                                            .foregroundColor(Double(index) <= rating ? .accent : .textTertiary)
                                    }
                                }
                            }
                        }
                        
                        // Title
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Review Title")
                                .font(.system(size: 15, weight: .medium))
                                .foregroundColor(.textPrimary)
                            
                            TextField("Summarize your experience", text: $title)
                                .textFieldStyle()
                        }
                        
                        // Comment
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Your Review")
                                .font(.system(size: 15, weight: .medium))
                                .foregroundColor(.textPrimary)
                            
                            TextEditor(text: $comment)
                                .frame(height: 150)
                                .padding(8)
                                .background(Color.surfaceBackground)
                                .cornerRadius(AppRadius.md)
                                .overlay(
                                    RoundedRectangle(cornerRadius: AppRadius.md)
                                        .stroke(Color.textTertiary.opacity(0.2), lineWidth: 1)
                                )
                        }
                        
                        // Submit Button
                        Button(action: submitReview) {
                            if isSubmitting {
                                ProgressView()
                                    .tint(.white)
                            } else {
                                Text("Submit Review")
                            }
                        }
                        .primaryButton()
                        .disabled(rating == 0 || title.isEmpty || comment.isEmpty || isSubmitting)
                        .opacity((rating == 0 || title.isEmpty || comment.isEmpty) ? 0.5 : 1.0)
                    }
                    .padding()
                }
            }
            .navigationTitle("Write Review")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    private func submitReview() {
        isSubmitting = true
        
        // Simulate submission
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            isSubmitting = false
            dismiss()
        }
    }
}
