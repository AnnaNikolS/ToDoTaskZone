//
//  PieChartView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 31.08.2025.
//

import SwiftUI
import Charts

// MARK: - Data Model
struct PieChartDataPoint: Identifiable, Equatable {
    let id = UUID()
    let category: Category
    let count: Int
    
    static func == (lhs: PieChartDataPoint, rhs: PieChartDataPoint) -> Bool {
        lhs.category == rhs.category && lhs.count == rhs.count
    }
}

// MARK: - PieChartView
struct PieChartView: View {
    let data: [Category: Int]
    @State private var selectedAngle: Double?
    
    // MARK: - Private properties
    private var sortedData: [PieChartDataPoint] {
        data
            .map { PieChartDataPoint(category: $0.key, count: $0.value) }
            .filter { $0.count > 0 }
            .sorted { $0.count > $1.count }
    }
    
    private var total: Int {
        data.values.reduce(0, +)
    }
    
    private var categoryRanges: [(range: Range<Double>, category: Category)] {
        var ranges: [(range: Range<Double>, category: Category)] = []
        var cumulativeValue: Double = 0
        
        for point in sortedData {
            let value = Double(point.count)
            let range = cumulativeValue ..< (cumulativeValue + value)
            ranges.append((range: range, category: point.category))
            cumulativeValue += value
        }
        
        return ranges
    }
    
    private var selectedItem: PieChartDataPoint? {
        guard let selectedAngle else { return nil }
        if let selected = categoryRanges.first(where: { $0.range.contains(selectedAngle) }) {
            return sortedData.first { $0.category == selected.category }
        }
        return nil
    }
    
    // MARK: - Subviews
    private var titleView: some View {
        VStack(spacing: 4) {
            if total == 0 {
                Text("No data")
                    .font(.subheadline)
                    .foregroundStyle(.gray)
            } else {
                Text("\((selectedItem?.count ?? total).formatted())")
                    .font(.headline)
                    .foregroundStyle(.primary)
            }
        }
    }
    
    // MARK: - Body
    var body: some View {
        Chart {
            if total == 0 {
                SectorMark(
                    angle: .value("Count", 360),
                    innerRadius: .ratio(0.6),
                    angularInset: 2
                )
                .cornerRadius(5)
                .foregroundStyle(.gray.opacity(0.3))
            } else {
                ForEach(sortedData) { point in
                    SectorMark(
                        angle: .value("Count", point.count),
                        innerRadius: .ratio(0.6),
                        angularInset: 2
                    )
                    .cornerRadius(5)
                    .foregroundStyle(point.category.color)
                    .opacity(selectedItem == nil ? 1 : selectedItem?.category == point.category ? 1 : 0.5)
                }
            }
        }
        .chartBackground { chartProxy in
            GeometryReader { geometry in
                if let anchor = chartProxy.plotFrame {
                    let frame = geometry[anchor]
                    titleView
                        .position(x: frame.midX, y: frame.midY)
                }
            }
        }
        .animation(.interactiveSpring, value: sortedData)
        .chartAngleSelection(value: $selectedAngle)
        .frame(height: 150)
    }
}

#Preview {
    PieChartView(data: [
        .work: 8,
        .sport: 4,
        .holiday: 1,
        .notSelected: 0
    ])
}
