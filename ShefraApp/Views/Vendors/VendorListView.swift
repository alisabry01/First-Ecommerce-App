//
//  VendorListView.swift
//  Shefra
//
//  List of all vendors
//

import SwiftUI

struct VendorListView: View {
    let vendors = MockDataService.shared.vendors
    
    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 16) {
                    ForEach(vendors) { vendor in
                        NavigationLink(destination: VendorDetailView(vendor: vendor)) {
                            VendorCard(vendor: vendor)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding()
            }
        }
        .navigationTitle("All Stores")
    }
}
