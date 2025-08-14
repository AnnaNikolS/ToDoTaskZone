//
//  ChartDetails.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 13.08.2025.
//

import SwiftUI

struct ChartDetails: View {
    let data: [BarChartData]
    let selectedDate: Date?
    let totalCompleted: Int
    let periodRangeString: String
    let dateFormatter: DateFormatter
    
    var body: some View {
        VStack(alignment: .leading) {
            if let selectedDate = selectedDate,
               let point = data.first(where: { Calendar.current.isDate($0.date, inSameDayAs: selectedDate) }) {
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
                Text("completed tasks")
                    .font(.headline)
                Text("\(totalCompleted)")
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(LinearGradient(
                        gradient: Gradient(colors: [Color(.pupleTZ), Color(.blueTZ)]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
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
    ChartDetails(
        data: [
            BarChartData(
                date: Date(),
                value: 20,
                startDate: Date(),
                endDate: Date()
            )
        ],
        selectedDate: nil,
        totalCompleted: 10,
        periodRangeString: "1 Aug 2025 - 7 Aug 2025",
        dateFormatter: DateFormatter()
    )
}
