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
    @StateObject private var trendViewModel = TrendViewModel()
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
                    HStack {
                        Text("Selected period:")
                            .font(.callout)
                            .foregroundStyle(.secondary)
                        Spacer()
                        Menu {
                            Picker(selection: $viewModel.selectedPeriod, label: EmptyView()) {
                                ForEach(Period.allCases, id: \.self) { period in
                                    Text(period.displayName).tag(period)
                                }
                            }
                            .pickerStyle(.inline)
                        } label: {
                            HStack(spacing: 4) {
                                Image(systemName: "calendar")
                                Text(viewModel.selectedPeriod.displayName)
                                Image(systemName: "chevron.down")
                            }
                            .font(.callout.bold())
                            .foregroundColor(.primary)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.top, 8)
                    VStack(spacing: 16) {
                        StreakView(streak: viewModel.currentStreak(), motivationPhrase: viewModel.motivationPhrase())
                            .padding([.leading, .trailing])
                        NavigationLink {
                            BarChartCompletedTasksView(initialPeriod: viewModel.selectedPeriod)
                        } label: {
                            CompletedTasksCard(
                                completedCount: viewModel.completedTasksCount(in: viewModel.selectedPeriod),
                                totalCount: viewModel.totalTasksCount(in: viewModel.selectedPeriod)
                            )
                            .id(viewModel.selectedPeriod)
                            .contentShape(Rectangle())
                            .padding([.leading, .trailing])
                        }
                        .buttonStyle(PlainButtonStyle())
                        NavigationLink {
                            BarChartMissedTasksView(initialPeriod: viewModel.selectedPeriod)
                        } label: {
                            MissedTasksCard(
                                missedCount: viewModel.missedTasksCount(in: viewModel.selectedPeriod),
                                totalCount: viewModel.totalTasksCount(in: viewModel.selectedPeriod)
                            )
                            .id(viewModel.selectedPeriod)
                            .contentShape(Rectangle())
                            .padding([.leading, .trailing])
                        }
                        .buttonStyle(PlainButtonStyle())
                        
                        if trendViewModel.calculatePeriodData(for: viewModel.selectedPeriod, startDate: Date()).total > 0 &&
                            trendViewModel.calculatePeriodData(for: viewModel.selectedPeriod, startDate: trendViewModel.previousPeriodStart(for: viewModel.selectedPeriod, startDate: Date())).total > 0 {
                            TrendCards()
                                .environmentObject(trendViewModel)
                        }
                        NavigationLink {
                            CategoryDetailView(period: viewModel.selectedPeriod)
                        } label: {
                            CategoryCardView()
                                .id(viewModel.selectedPeriod)
                                .contentShape(Rectangle())
                        }
                        .buttonStyle(PlainButtonStyle())
                        CategoryInsightCard()
                            .environmentObject(trendViewModel)
                            .environmentObject(viewModel)
                    }
                    .padding(.top, 10)
                }
            }
            .coordinateSpace(name: "scroll")
            .onPreferenceChange(ScrollOffsetPreferenceKey.self) { value in
                onScrollChange(value.y)
            }
            .navigationTitle("Analytics")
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
            trendViewModel.updateTrends(with: viewModel.tasks, for: viewModel.selectedPeriod, startDate: Date())
        }
        .onChange(of: viewModel.selectedPeriod) { newPeriod in
            viewModel.saveSelectedPeriod(newPeriod)
            trendViewModel.updateTrends(with: viewModel.tasks, for: newPeriod, startDate: Date())
        }
        .onChange(of: viewModel.tasks) { _ in
            trendViewModel.updateTrends(with: viewModel.tasks, for: viewModel.selectedPeriod, startDate: Date())
        }
    }
}

#Preview {
    AnalyticsView()
        .environmentObject(TasksViewModel())
}
