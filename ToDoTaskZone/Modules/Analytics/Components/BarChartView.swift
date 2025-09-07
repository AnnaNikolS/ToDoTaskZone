//
//  ChartView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 13.08.2025.
//

import SwiftUI
import Charts

struct BarChartView: View {
    let data: [BarChartData]
    let period: Period
    @Binding var selectedDate: Date?
    @EnvironmentObject var languageManager: LanguageManager
    
    // MARK: - Date Formatter
    private let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        return formatter
    }()
    
    // MARK: - Formatted Data
    private var formattedData: [(label: String, date: Date, value: Int)] {
        configureDateFormatter()
        return data.map { item in
            (label: label(for: item.date), date: item.date, value: item.value)
        }
    }
    
    // MARK: - Body
    var body: some View {
        Chart {
            ForEach(formattedData, id: \.date) { item in
                BarMark(
                    x: .value("Date", item.date, unit: periodUnit(for: period)),
                    y: .value("Completed Tasks", item.value)
                )
                .foregroundStyle(LinearGradient(
                    gradient: Gradient(colors: [Color(.pupleTZ), Color(.blueTZ)]),
                    startPoint: .top,
                    endPoint: .bottom
                ))
            }
        }
        .chartXAxis {
            AxisMarks(values: axisDates()) { value in
                if let date = value.as(Date.self) {
                    AxisValueLabel {
                        Text(label(for: date))
                            .font(.caption2)
                    }
                    AxisGridLine()
                }
            }
        }
        .chartYScale(domain: 0 ... (data.map { Double($0.value) }.max() ?? 0) + 0.5)
        .frame(height: 200)
        .padding(.horizontal)
        .id(languageManager.locale.identifier)
        .onTapGesture {
            selectedDate = nil
        }
    }
    
    // MARK: - Axis Dates
    private func axisDates() -> [Date] {
        switch period {
        case .week, .year:
            return data.map { $0.date }
        case .month:
            var result: [Date] = []
            let calendar = Calendar.current
            for item in data {
                let weekStart = calendar.dateInterval(of: .weekOfMonth, for: item.date)?.start ?? item.date
                if !result.contains(where: { calendar.isDate($0, inSameDayAs: weekStart) }) {
                    result.append(weekStart)
                }
            }
            return result
        }
    }
    
    // MARK: - Period Unit
    private func periodUnit(for period: Period) -> Calendar.Component {
        switch period {
        case .week, .month: return .day
        case .year: return .month
        }
    }
    
    // MARK: - Configure DateFormatter
    private func configureDateFormatter() {
        dateFormatter.locale = languageManager.locale
        if languageManager.locale.identifier.hasPrefix("ru") {
            dateFormatter.shortMonthSymbols = ["Я", "Ф", "М", "А", "М", "И", "И", "А", "С", "О", "Н", "Д"]
        } else {
            dateFormatter.shortMonthSymbols = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]
        }
        dateFormatter.dateFormat = {
            switch period {
            case .week: return "E"
            case .month: return "d"
            case .year: return "MMM"
            }
        }()
    }
    
    // MARK: - Label Formatter
    private func label(for date: Date) -> String {
        configureDateFormatter()
        let result = dateFormatter.string(from: date)
        return result
    }
}
