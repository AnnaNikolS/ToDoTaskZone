//
//  CompletionTrendCard.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 20.08.2025.
//

import SwiftUI

struct TrendCards: View {
    @EnvironmentObject var trendViewModel: TrendViewModel
    
    var body: some View {
        HStack {
            Text("Compared to the previous period:")
                .foregroundStyle(.secondary)
                .font(.headline)
            Spacer()
        }
        .padding(.leading, 24)
        .padding(.bottom, -8)
        HStack {
            VStack(alignment: .leading, spacing: 8) {
                Text("Completed tasks")
                    .font(.callout)
                Image(
                    systemName: trendViewModel.completionDifference == 0 ? "chart.line.flattrend.xyaxis" :
                        trendViewModel.completionDifference > 0 ? "chart.line.uptrend.xyaxis" :
                        "chart.line.downtrend.xyaxis"
                )
                .font(.title2)
                .foregroundColor(trendViewModel.completionDifference > 0 ? .green : trendViewModel.completionDifference < 0 ? .red : .yellow)
                Text(trendViewModel.completionDifference == 0 ? "No Change" :
                        trendViewModel.completionDifference > 0 ? "More by \(trendViewModel.completionDifference) tasks" :
                        "Less by \(abs(trendViewModel.completionDifference)) tasks")
                .font(.headline)
                .foregroundColor(trendViewModel.completionDifference > 0 ? .green : trendViewModel.completionDifference < 0 ? .red : .gray)
            }
            .padding(8)
            .frame(width: UIScreen.main.bounds.width / 2 - 24, alignment: .leading)
            .background(Color(.cardColor))
            .cornerRadius(12)
            Spacer()
            VStack(alignment: .leading, spacing: 8) {
                Text("Missed tasks")
                    .font(.callout)
                Image(
                    systemName: trendViewModel.missedDifference == 0 ? "chart.line.flattrend.xyaxis" :
                        trendViewModel.missedDifference > 0 ? "chart.line.uptrend.xyaxis" :
                        "chart.line.downtrend.xyaxis"
                )
                .font(.title2)
                .foregroundColor(trendViewModel.missedDifference > 0 ? .red : trendViewModel.missedDifference < 0 ? .green : .yellow)
                
                Text(trendViewModel.missedDifference == 0 ? "No Change" :
                        trendViewModel.missedDifference > 0 ? "More by \(trendViewModel.missedDifference) tasks" :
                        "Less by \(abs(trendViewModel.missedDifference)) tasks")
                .font(.headline)
                .foregroundColor(trendViewModel.missedDifference > 0 ? .red : trendViewModel.missedDifference < 0 ? .green : .gray)
            }
            .padding(8)
            .frame(width: UIScreen.main.bounds.width / 2 - 24, alignment: .leading)
            .background(Color(.cardColor))
            .cornerRadius(12)
        }
        .padding([.leading, .trailing])
    }
}

#Preview {
    AnalyticsView()
        .environmentObject(TasksViewModel())
        .environmentObject(TrendViewModel())
}
