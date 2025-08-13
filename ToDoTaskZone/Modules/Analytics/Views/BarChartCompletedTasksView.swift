//
//  CompletedTasksChartView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 13.08.2025.
//

import SwiftUI
import Charts

struct BarChartCompletedTasksView: View {
    @EnvironmentObject var viewModel: TasksViewModel
    let initialPeriod: Period
    
    @State private var selectedPeriod: Period
    @State private var currentStartDate: Date = Date()
    @State private var selectedLabel: String?
    
    private let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMMM yyyy"
        formatter.locale = Locale(identifier: "ru_RU")
        return formatter
    }()
    
    private let monthFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        formatter.locale = Locale(identifier: "ru_RU")
        return formatter
    }()
    
    var data: [BarChartData] {
        viewModel.chartData(for: selectedPeriod, startDate: currentStartDate)
    }
    
    var totalCompleted: Int {
        data.reduce(0) { $0 + $1.value }
    }
    
    var periodRangeString: String {
        let calendar = Calendar.current
        switch selectedPeriod {
        case .week:
            let weekStart = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: currentStartDate))!
            let weekEnd = calendar.date(byAdding: .day, value: 6, to: weekStart)!
            return "\(dateFormatter.string(from: weekStart)) - \(dateFormatter.string(from: weekEnd))"
        case .month:
            return monthFormatter.string(from: currentStartDate)
        case .year:
            let year = calendar.component(.year, from: currentStartDate)
            return "\(year) г."
        }
    }
    
    
    init(initialPeriod: Period) {
        self.initialPeriod = initialPeriod
        _selectedPeriod = State(initialValue: initialPeriod)
        _currentStartDate = State(initialValue: Date())
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    PeriodPicker(selectedPeriod: $selectedPeriod)
                    
                    BarChartView(data: data, selectedLabel: $selectedLabel, currentStartDate: currentStartDate)
                    
                    ChartDetails(
                        data: data,
                        selectedLabel: selectedLabel,
                        totalCompleted: totalCompleted,
                        periodRangeString: periodRangeString,
                        dateFormatter: dateFormatter,
                        monthFormatter: monthFormatter
                    )
                }
            }
            .navigationTitle("Completed tasks")
            .background(Color.black.ignoresSafeArea())
        }
        .onChange(of: selectedPeriod) { _ in
            currentStartDate = Date()
        }
        .onAppear {
            currentStartDate = Date()
        }
    }
}

#Preview {
    BarChartCompletedTasksView(initialPeriod: .week)
        .environmentObject(TasksViewModel())
}
