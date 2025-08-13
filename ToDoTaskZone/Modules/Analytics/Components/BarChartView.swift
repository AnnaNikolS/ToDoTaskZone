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
    @Binding var selectedLabel: String?
    @State private var currentStartDate: Date
    
    init(data: [BarChartData], selectedLabel: Binding<String?>, currentStartDate: Date) {
        self.data = data
        self._selectedLabel = selectedLabel
        self._currentStartDate = State(initialValue: currentStartDate)
    }
    
    var body: some View {
        Chart(data, id: \.label) { point in
            BarMark(
                x: .value("Label", point.label),
                y: .value("Value", point.value)
            )
            .foregroundStyle(Color.orange)
        }
        .chartYScale(domain: 0 ... (data.map { $0.value }.max() ?? 0) + 5)
        .chartScrollableAxes(.horizontal)
        .chartXSelection(value: $selectedLabel)
        .frame(height: 300)
        .padding()
        .gesture(
            DragGesture()
                .onEnded { value in
                    let calendar = Calendar.current
                    let component: Calendar.Component = .weekOfYear
                    if value.translation.width < -50 {
                        if let newStart = calendar.date(byAdding: component, value: -1, to: currentStartDate) {
                            currentStartDate = newStart
                        }
                    } else if value.translation.width > 50 {
                        if let newStart = calendar.date(byAdding: component, value: 1, to: currentStartDate) {
                            currentStartDate = newStart
                        }
                    }
                }
        )
    }
}

#Preview {
    BarChartView(data: [BarChartData(label: "M", value: 5, startDate: Date(), endDate: Date())], selectedLabel: .constant(nil), currentStartDate: Date())
}
