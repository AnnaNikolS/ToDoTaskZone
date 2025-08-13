//
//  ChartDetails.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 13.08.2025.
//

import SwiftUI

struct ChartDetails: View {
    let data: [BarChartData]
    let selectedLabel: String?
    let totalCompleted: Int
    let periodRangeString: String
    let dateFormatter: DateFormatter
    let monthFormatter: DateFormatter
    
    var body: some View {
        VStack(alignment: .leading) {
            if let selectedLabel = selectedLabel,
               let point = data.first(where: { $0.label == selectedLabel }) {
                Text("\(point.value) completed tasks")
                    .font(.headline)
                if Calendar.current.isDate(point.startDate, inSameDayAs: point.endDate) {
                    Text("Date: \(dateFormatter.string(from: point.startDate))")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                } else {
                    Text("Period: \(dateFormatter.string(from: point.startDate)) - \(dateFormatter.string(from: point.endDate))")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            } else {
                Text("\(totalCompleted) completed tasks")
                    .font(.headline)
                Text(periodRangeString)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
    }
}

#Preview {
    ChartDetails(
        data: [BarChartData(label: "M", value: 5, startDate: Date(), endDate: Date())],
        selectedLabel: nil,
        totalCompleted: 10,
        periodRangeString: "1 Aug 2025 - 7 Aug 2025",
        dateFormatter: DateFormatter(),
        monthFormatter: DateFormatter()
    )
}
