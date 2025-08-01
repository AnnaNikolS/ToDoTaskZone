//
//  CalendarView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 28.07.2025.
//

import SwiftUI

struct CalendarView: View {
    // MARK: - Properties
    @EnvironmentObject var viewModel: TasksViewModel
    @ObservedObject var calendarViewModel: CalendarGridViewModel
    
    // MARK: - Body
    var body: some View {
        ZStack {
            RadialGradientView(
                colors: [Color(.pinkTZ), Color(.pupleTZ), Color(.blueTZ)],
                location: .bottomLeading,
                endRadius: viewModel.endRadius,
                startRadius: viewModel.startRadius
            )
            VStack {
                HStack {
                    navigationButton(action: {
                        changeDate(by: -1)
                    }, systemImage: "chevron.left")
                    Spacer()
                    Text(viewModel.dayMonthFormatter.string(from: calendarViewModel.currentDate))
                        .font(.system(size: 20))
                        .font(.caption)
                        .foregroundStyle(.white)
                    Spacer()
                    navigationButton(action: {
                        changeDate(by: 1)
                    }, systemImage: "chevron.right")
                }
                calendarView
                    .padding(.bottom, -12)
            }
            .padding([.leading, .trailing, .top], 16)
            .offset(y: -20)
        }
        .clipShape(RoundedRectangle(cornerRadius: 30))
        .padding([.leading, .trailing], 8)
        .onAppear {
            viewModel.setCalendarViewModel(calendarViewModel)
        }
        .onChange(of: viewModel.tasks) { newTasks in
            calendarViewModel.tasks = newTasks
        }
    }
    
    // MARK: - Private Methods
    private func navigationButton(action: @escaping () -> Void, systemImage: String) -> some View {
        Button(action: {
            withAnimation(.linear) {
                action()
            }
        }) {
            Image(systemName: systemImage)
                .foregroundStyle(.white)
                .padding()
        }
    }
    
    private func changeDate(by value: Int) {
        let dateComponent: Calendar.Component = viewModel.showMiniCalendar ? .weekOfMonth : .month
        calendarViewModel.currentDate = Calendar.current.date(byAdding: dateComponent, value: value, to: calendarViewModel.currentDate)!
    }
    
    // MARK: - View Builders
    @ViewBuilder
    private var calendarView: some View {
        if viewModel.showMiniCalendar {
            MiniCalendarGridView(viewModel: calendarViewModel)
        } else {
            CalendarGridView(viewModel: calendarViewModel)
        }
    }
}

#Preview {
    let mockContext = PersistenceController.preview.container.viewContext
    
    let viewModel = TasksViewModel(container: PersistenceController.preview.container)
    
    let calendarViewModel = CalendarGridViewModel(currentDate: Date(), tasks: [])
    
    return CalendarView(calendarViewModel: calendarViewModel)
        .environmentObject(viewModel)
        .environment(\.managedObjectContext, mockContext)
        .padding()
}
