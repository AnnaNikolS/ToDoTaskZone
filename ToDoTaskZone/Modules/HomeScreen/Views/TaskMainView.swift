//
//  TaskMainView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 20.07.2025.
//

import SwiftUI

struct TaskMainView: View {
    // MARK: - ViewModels
    @StateObject private var tasksViewModel = TasksViewModel()
    @StateObject private var calendarViewModel = CalendarGridViewModel(currentDate: Date(), tasks: [])
    
    var body: some View {
        TabView {
            TasksView(calendarViewModel: calendarViewModel)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .environmentObject(tasksViewModel)
                .onAppear {
                    tasksViewModel.setCalendarViewModel(calendarViewModel)
                }
            AnalyticsView(/*tasksViewModel: tasksViewModel*/)
                .environmentObject(TasksViewModel())
                .tabItem {
                    Label("Analytics", systemImage: "chart.bar.xaxis")
                }
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.crop.circle.fill")
                }
        }
    }
}

#Preview {
    TaskMainView()
}
