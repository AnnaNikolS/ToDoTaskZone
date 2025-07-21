//
//  OnboardingScreen.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 21.07.2025.
//

import SwiftUI

struct OnboardingScreen: View {
    // MARK: - Properties
    @State private var currentScreen = 0
    @AppStorage("hasCompletedOnboarding") private var isOnboardingComplete = false
    
    // MARK: - Properties
    private let screenData: [(image: String, title: String, description: String)] = [
        ("organize2Image", "Organize Your Tasks", "Manage tasks, achieve goals, and stay organized with TaskZone."),
        ("organizeImage", "Categorize with Ease", "Sort tasks into custom categories to keep your work, personal life, and goals organized."),
        ("analyticImage", "Track Your Progress", "Analyze completed and missed tasks over time to boost productivity and stay on track.")
    ]
    private let indicatorColors: [Color] = [.purple.opacity(0.8), .pink.opacity(0.8), .blue.opacity(0.8)]
    
    // MARK: - Body
    var body: some View {
        if isOnboardingComplete {
            TaskMainView()
                .transition(.opacity)
        } else {
            GeometryReader { geometry in
                ZStack {
                    VStack(spacing: geometry.size.height * 0.03) {
                        HStack {
                            Button(action: {
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    isOnboardingComplete = true
                                }
                            }) {
                                Text("Skip")
                                    .font(.system(size: geometry.size.width * 0.05, weight: .regular))
                                    .foregroundColor(.gray)
                                    .padding(geometry.size.width * 0.04)
                            }
                            Spacer()
                        }
                        .padding(.top, geometry.size.height * 0.03)
                        .padding(.leading, geometry.size.width * 0.08)
                        
                        // Screen Content
                        OnboardingContentView(
                            image: screenData[currentScreen].image,
                            title: screenData[currentScreen].title,
                            description: screenData[currentScreen].description,
                            geometry: geometry
                        )
                        .transition(.opacity)
                        
                        Spacer()
                        
                        // Progress Indicators
                        HStack(spacing: geometry.size.width * 0.025) {
                            ForEach(0..<3) { index in
                                Capsule()
                                    .frame(width: geometry.size.width * 0.06, height: geometry.size.height * 0.01)
                                    .foregroundColor(index == currentScreen ? indicatorColors[index] : .gray.opacity(0.3))
                            }
                        }
                        .padding(.bottom, geometry.size.height * 0.03)
                        
                        // Navigation Buttons
                        HStack {
                            Button(action: {
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    if currentScreen > 0 {
                                        currentScreen -= 1
                                    }
                                }
                            }) {
                                Text("Back")
                                    .font(.system(size: geometry.size.width * 0.045, weight: .bold))
                                    .foregroundColor(.gray)
                                    .frame(width: geometry.size.width * 0.3, height: geometry.size.height * 0.06)
                                    .background(.gray.opacity(0.12))
                                    .cornerRadius(geometry.size.width * 0.03)
                                    .opacity(currentScreen > 0 ? 1 : 0)
                            }
                            .disabled(currentScreen == 0)
                            
                            Spacer()
                            
                            Button(action: {
                                withAnimation(.easeInOut(duration: 0.3)) {
                                    if currentScreen < 2 {
                                        currentScreen += 1
                                    } else {
                                        isOnboardingComplete = true
                                    }
                                }
                            }) {
                                Text(currentScreen == 2 ? "Start" : "Next")
                                    .font(.system(size: geometry.size.width * 0.045, weight: .bold))
                                    .foregroundColor(.white)
                                    .padding(geometry.size.width * 0.04)
                                    .frame(width: geometry.size.width * 0.3, height: geometry.size.height * 0.06)
                                    .background(
                                        RadialGradient(
                                            colors: [.pink.opacity(0.8), .purple.opacity(0.8), .blue.opacity(0.8)],
                                            center: .bottomLeading,
                                            startRadius: 5,
                                            endRadius: 120
                                        )
                                    )
                                    .cornerRadius(geometry.size.width * 0.03)
                            }
                        }
                        .padding(.horizontal, geometry.size.width * 0.08)
                        .padding(.bottom, geometry.size.height * 0.04)
                    }
                }
            }
            .animation(.easeInOut(duration: 0.3), value: currentScreen)
            .animation(.easeInOut(duration: 0.3), value: isOnboardingComplete)
        }
    }
}

#Preview {
    OnboardingScreen()
}
