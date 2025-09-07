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
    @EnvironmentObject var languageManager: LanguageManager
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
        scrollPosition < minHeight ? calculateEndPointForScrollPosition(scrollPosition) : heightPercentage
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
                VStack(alignment: .leading) {
                    StreakView(streak: viewModel.currentStreak(), motivationPhrase: viewModel.motivationPhrase())
                        .padding([.leading, .trailing])
                    CompletedTodayCard()
                        .padding([.leading, .trailing])
                    periodPicker
                    AnalyticsCardsView()
                        .environmentObject(viewModel)
                        .environmentObject(trendViewModel)
                }
            }
            .coordinateSpace(name: "scroll")
            .onPreferenceChange(ScrollOffsetPreferenceKey.self) { value in
                onScrollChange(value.y)
            }
            .navigationTitle(Text("Analytics".localized))
            .id(languageManager.locale.identifier)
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
    
    private var periodPicker: some View {
        HStack {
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
    }
}

#Preview {
    AnalyticsView()
        .environmentObject(TasksViewModel())
        .environment(\.locale, LanguageManager().locale)
        .environmentObject(LanguageManager())
}
