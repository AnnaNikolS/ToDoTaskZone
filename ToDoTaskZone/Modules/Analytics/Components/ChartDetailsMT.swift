//
//  ChartDetailsMT.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 15.08.2025.
//

import SwiftUI

struct ChartDetailsMT: View {
    // MARK: - Properties
    let data: [BarChartData]
    let selectedDate: Date?
    let totalMissed: Int
    let dateFormatter: DateFormatter
    
    // MARK: - Body
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("missed tasks")
                .font(.headline)
            Text("\(totalMissed)")
                .font(.largeTitle)
                .bold()
                .foregroundStyle(LinearGradient(
                    gradient: Gradient(colors: [Color.red, Color.orange]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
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
        dateFormatter: DateFormatter()
    )
}
