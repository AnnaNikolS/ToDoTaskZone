//
//  ChartDetails.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 13.08.2025.
//

import SwiftUI

struct ChartDetails: View {
    // MARK: - Properties
    let data: [BarChartData]
    let selectedDate: Date?
    let totalCompleted: Int
    let dateFormatter: DateFormatter
    
    // MARK: - Body
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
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
        dateFormatter: DateFormatter()
    )
}
