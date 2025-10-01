//
//  CarousalView.swift
//  Carousal
//
//  Created by Rahul Pengoria on 01/10/25.
//

import SwiftUI

/// A horizontally scrollable carousel that displays images with interactive scaling
/// and a page control indicator below it.

/// Example:
/// ```swift
/// CarousalView(images: ["barcelona", "dubai", "london", "nyc", "paris"])
/// ```
struct CarousalView: View {
    
    /// The list of image asset names to display in the carousel.
    let images: [String]
    
    /// The currently selected image index in the carousel.
    /// Bound to `.scrollPosition` to keep track of the page.
    @State private var selectedId: Int? = 0
    
    var body: some View {
        VStack {
            carousalView()
            pageControlView()
        }
        .onAppear {
            // Start from the middle image if available.
            selectedId = images.count / 2
        }
    }
    
    // MARK: - Carousel
    
    /// Creates the horizontally scrollable carousel.
    @ViewBuilder
    private func carousalView() -> some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 20) {
                ForEach(Array(images.enumerated()), id: \.0) { index, item in
                    Image(item)
                        .resizable()
                        .aspectRatio(1, contentMode: .fill)
                        .frame(maxHeight: 200)
                        .clipped()
                        .cornerRadius(12)
                        .containerRelativeFrame(.horizontal,
                                                count: 1,
                                                spacing: 0)
                        .scrollTransition { content, phase in
                            content
                                .scaleEffect(phase.isIdentity ? 1.2 : 1.0)
                        }
                        .zIndex(selectedId == index ? 1 : 0)
                }
            }
            .scrollTargetLayout()
        }
        .contentMargins(80, for: .automatic)
        .scrollTargetBehavior(.viewAligned)
        // Keeps track of which page is currently visible
        .scrollPosition(id: $selectedId)
    }
    
    // MARK: - Page Control
    
    /// A row of dots below the carousel that represent pages.
    @ViewBuilder
    private func pageControlView() -> some View {
        PageControl(count: images.count,
                    scrollId: $selectedId)
    }
}

/// A simple page indicator for a carousel view.
struct PageControl: View {
    
    let count: Int
    @Binding var scrollId: Int?
    
    var body: some View {
        HStack {
            ForEach(0..<count, id: \.self) { index in
                Circle()
                    .frame(width: 10, height: 10)
                    .foregroundColor(scrollId == index ? .blue : .gray)
            }
        }
    }
}
