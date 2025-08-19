//
//  BarChartMissedTasksView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 15.08.2025.
//

import SwiftUI
import Charts

struct BarChartMissedTasksView: View {
    @EnvironmentObject var tasksViewModel: TasksViewModel
    
    // MARK: - Input
    let initialPeriod: Period
    
    // MARK: - State
    @State private var selectedPeriod: Period
    @State private var currentStartDate: Date = Date()
    @State private var selectedDate: Date?
    
    // MARK: - Formatters
    private let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMM yyyy"
        formatter.locale = Locale(identifier: "en_US")
        return formatter
    }()
    
    private let monthFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM yyyy"
        formatter.locale = Locale(identifier: "en_US")
        return formatter
    }()
    
    // MARK: - Computed Data
    private var data: [BarChartData] {
        tasksViewModel.chartDataMissed(for: selectedPeriod, startDate: currentStartDate)
    }
    
    private var totalMissed: Int {
        data.reduce(0) { $0 + $1.value }
    }
    
    private var periodRangeString: String {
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
            return "\(year)"
        }
    }
    
    // MARK: - Init
    init(initialPeriod: Period) {
        self.initialPeriod = initialPeriod
        _selectedPeriod = State(initialValue: initialPeriod)
        _currentStartDate = State(initialValue: Date())
    }
    
    // MARK: - Body
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    PeriodPicker(selectedPeriod: $selectedPeriod)
                    ChartDetailsMT(
                        data: data,
                        selectedDate: selectedDate,
                        totalMissed: totalMissed,
                        dateFormatter: dateFormatter
                    )
                    HStack {
                        Button(action: {
                            withAnimation {
                                switch selectedPeriod {
                                case .week:
                                    currentStartDate = Calendar.current.date(byAdding: .day, value: -7, to: currentStartDate) ?? currentStartDate
                                case .month:
                                    currentStartDate = Calendar.current.date(byAdding: .month, value: -1, to: currentStartDate) ?? currentStartDate
                                case .year:
                                    currentStartDate = Calendar.current.date(byAdding: .year, value: -1, to: currentStartDate) ?? currentStartDate
                                }
                            }
                        }) {
                            Image(systemName: "chevron.left.circle.fill")
                                .font(.title2)
                                .foregroundStyle(Color(.systemGray2))
                        }
                        Spacer()
                        Text(periodRangeString)
                            .font(.headline)
                            .foregroundColor(.primary)
                        Spacer()
                        Button(action: {
                            withAnimation {
                                switch selectedPeriod {
                                case .week:
                                    currentStartDate = Calendar.current.date(byAdding: .day, value: 7, to: currentStartDate) ?? currentStartDate
                                case .month:
                                    currentStartDate = Calendar.current.date(byAdding: .month, value: 1, to: currentStartDate) ?? currentStartDate
                                case .year:
                                    currentStartDate = Calendar.current.date(byAdding: .year, value: 1, to: currentStartDate) ?? currentStartDate
                                }
                            }
                        }) {
                            Image(systemName: "chevron.right.circle.fill")
                                .font(.title2)
                                .foregroundStyle(Color(.systemGray2))
                        }
                    }
                    .padding(.horizontal)
                    BarChartMTView(
                        data: data,
                        period: selectedPeriod,
                        selectedDate: $selectedDate
                    )
                }
            }
            .navigationTitle("Missed Tasks")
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
    BarChartMissedTasksView(initialPeriod: .week)
        .environmentObject(TasksViewModel())
}
