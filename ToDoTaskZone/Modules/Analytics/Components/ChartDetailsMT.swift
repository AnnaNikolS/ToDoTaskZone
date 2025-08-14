//
//  ChartDetailsMT.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 15.08.2025.
//

import SwiftUI

struct ChartDetailsMT: View {
    let data: [BarChartData]
    let selectedDate: Date?
    let totalMissed: Int
    let periodRangeString: String
    let dateFormatter: DateFormatter
    
    var body: some View {
        VStack(alignment: .leading) {
            if let selectedDate = selectedDate,
               let point = data.first(where: { Calendar.current.isDate($0.date, inSameDayAs: selectedDate) }) {
                Text("\(point.value) missed tasks")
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
                Text("missed tasks")
                    .font(.headline)
                Text("\(totalMissed)")
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(LinearGradient(
                        gradient: Gradient(colors: [Color.red.opacity(0.8), Color.orange.opacity(0.8)]),
                        startPoint: .top,
                        endPoint: .bottom
                    ))
                Text(periodRangeString)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.leading)
    }
}

#Preview {
    ChartDetailsMT(
        data: [
            BarChartData(
                date: Date(),
                value: 20,
                startDate: Date(),
                endDate: Date()
            )
        ],
        selectedDate: nil,
        totalMissed: 10,
        periodRangeString: "1 Aug 2025 - 7 Aug 2025",
        dateFormatter: DateFormatter()
    )
}
