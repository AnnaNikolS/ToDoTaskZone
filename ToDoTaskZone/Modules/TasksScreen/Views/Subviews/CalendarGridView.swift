//
//  CalendarGridView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 28.07.2025.
//

import SwiftUI

struct CalendarGridView: View {
    
    // MARK: - Properties
    @ObservedObject var viewModel: CalendarGridViewModel
    private let dayComponentSize: CGFloat = 40
    private let circleSize: CGFloat = 8
    
    // MARK: - Body
    var body: some View {
        VStack {
            HStack {
                ForEach(viewModel.weekdaysArray.indices, id: \.self) { index in
                    let weekday = viewModel.weekdaysArray[index]
                    Text(weekday)
                        .frame(maxWidth: .infinity)
                        .font(.subheadline)
                        .foregroundColor(Color(UIColor.systemGray5))
                }
            }
            .padding(.bottom, 5)
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 15) {
                ForEach(0..<viewModel.firstDayOfWeek, id: \.self) { _ in
                    Color.clear
                        .frame(height: dayComponentSize)
                }
                ForEach(viewModel.days, id: \.self) { date in
                    dayView(for: date)
                }
            }
        }
    }
    
    // MARK: - Private Methods
    private func dayView(for date: Date) -> some View {
        let isToday = Calendar.current.isDateInToday(date)
        let isSelected = viewModel.selectedDate != nil && Calendar.current.isDate(date, inSameDayAs: viewModel.selectedDate!)
        let showSelection = isSelected && !isToday
        
        return VStack {
            Text("\(Calendar.current.component(.day, from: date))")
                .font(.headline)
                .foregroundStyle(.white)
            Circle()
                .frame(width: circleSize)
                .foregroundStyle(circleColor(for: date))
        }
        .frame(width: dayComponentSize, height: dayComponentSize + 10)
        .background(
            Group {
                if showSelection {
                    Color.white.opacity(0.15)
                } else if isToday {
                    Color.black.opacity(0.15)
                } else {
                    Color.clear
                }
            }
        )
        .cornerRadius(8)
        .onTapGesture {
            viewModel.selectDate(date)
        }
    }
    
    private func circleColor(for date: Date) -> Color {
        let tasks = viewModel.tasksForDate(date)
        if tasks.isEmpty {
            return .clear
        } else if !tasks.contains(where: { !($0.completed) }) {
            return .green.opacity(0.7)
        } else {
            return .white.opacity(0.7)
        }
    }
}

#Preview {
    let mockTasks: [TaskEntity] = []
    let viewModel = CalendarGridViewModel(currentDate: Date(), tasks: mockTasks)
    return CalendarGridView(viewModel: viewModel)
}
