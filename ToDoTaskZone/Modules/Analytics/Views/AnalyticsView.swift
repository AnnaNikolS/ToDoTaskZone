//
//  AnalyticsView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 06.08.2025.
//

import SwiftUI

struct AnalyticsView: View {
    // MARK: - Properties
    @EnvironmentObject var viewModel: TasksViewModel
    @State private var selectedPeriod: Period = .week
    @State private var gradientEndPoint: Double = 0
    
    private let heightPercentage = 0.4
    private let maxHeight = 350.0
    private let minHeight = 0.0
    
    // MARK: - Scroll calculations
    private func calculateEndPointForScrollPosition(_ scrollPosition: Double) -> Double {
        let absPos = abs(scrollPosition)
        let endPoint = heightPercentage - (heightPercentage / maxHeight) * absPos
        return endPoint.clamped(to: 0 ... heightPercentage)
    }
    
    private func checkScrollPosition(_ scrollPosition: Double) -> Double {
        scrollPosition < minHeight
        ? calculateEndPointForScrollPosition(scrollPosition)
        : heightPercentage
    }
    
    private func onScrollChange(_ scrollPosition: Double) {
        gradientEndPoint = checkScrollPosition(scrollPosition)
    }
    
    // MARK: - Body
    var body: some View {
        NavigationStack {
            ScrollView {
                GeometryReader { geometry in
                    Color.clear
                        .preference(
                            key: ScrollOffsetPreferenceKey.self,
                            value: geometry.frame(in: .named("scroll")).origin
                        )
                }
                .frame(height: 0)
                
                VStack(alignment: .leading, spacing: 20) {
                    // Period Picker Header
                    HStack {
                        Text("Selected period:")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Spacer()
                        Button(action: {
                            // Открыть выбор периода
                        }) {
                            HStack(spacing: 4) {
                                Image(systemName: "calendar")
                                Text(selectedPeriod.displayName)
                                Image(systemName: "chevron.down")
                            }
                            .font(.subheadline.bold())
                            .foregroundColor(.primary)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 8)
                    
                    // analytic blocks
                    VStack(spacing: 16) {
                        ForEach(0..<50, id: \.self) { _ in
                            CompletedTasksCard(
                                completedCount: viewModel.completedTasksCount(in: selectedPeriod),
                                totalCount: viewModel.totalTasksCount(in: selectedPeriod)
                            )
                            .padding([.leading, .trailing])
                        }
                    }
                    .padding(.top, 10)
                }
            }
            .coordinateSpace(name: "scroll")
            .onPreferenceChange(ScrollOffsetPreferenceKey.self) { value in
                onScrollChange(value.y)
            }
            .navigationTitle("Productivity Analytics")
            .scrollIndicators(.never)
            .navigationBarTitleDisplayMode(.large)
            .background(
                LinearGradient(
                    gradient: Gradient(
                        colors: [
                            Color(.gradientIndigoColor),
                            Color(.backgroundAnalytics)
                        ]
                    ),
                    startPoint: .top,
                    endPoint: UnitPoint(x: 0.5, y: gradientEndPoint)
                )
                .ignoresSafeArea()
            )
        }
        .onAppear {
            UINavigationBarAppearance.setupAnalyticsNavigationBarAppearance()
        }
    }
}

#Preview {
    AnalyticsView()
        .environmentObject(TasksViewModel())
}
