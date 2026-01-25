//
//  FavoritesView.swift
//  Shefra
//
//  Favorites view
//

import SwiftUI

struct FavoritesView: View {
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            EmptyStateView(
                icon: "heart.fill",
                title: "No Favorites Yet",
                message: "Save your favorite products for quick access"
            )
        }
        .navigationTitle("Favorites")
    }
}
