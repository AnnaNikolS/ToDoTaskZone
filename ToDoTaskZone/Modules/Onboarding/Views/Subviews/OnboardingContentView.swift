//
//  OnboardingContentView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 22.07.2025.
//

import SwiftUI

struct OnboardingContentView: View {
    let image: String
    let title: String
    let description: String
    let geometry: GeometryProxy
    
    var body: some View {
        VStack(spacing: geometry.size.height * 0.03) {
            Image(image)
                .resizable()
                .scaledToFit()
                .frame(height: geometry.size.height * 0.4)
            Text(title)
                .font(.system(size: geometry.size.width * 0.07, weight: .bold))
                .foregroundColor(.primary)
            Text(description)
                .font(.system(size: geometry.size.width * 0.045))
                .multilineTextAlignment(.center)
                .padding(.horizontal, geometry.size.width * 0.08)
                .foregroundColor(.secondary)
                .minimumScaleFactor(0.8)
        }
    }
}
