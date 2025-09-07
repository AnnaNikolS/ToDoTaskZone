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
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            TasksView(calendarViewModel: calendarViewModel)
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)
                .environmentObject(tasksViewModel)
                .onAppear {
                    UINavigationBarAppearance.setupAnalyticsNavigationBarAppearance()
                    tasksViewModel.setCalendarViewModel(calendarViewModel)
                }
            AnalyticsView()
                .environmentObject(tasksViewModel)
                .tabItem {
                    Label("Analytics", systemImage: "chart.bar.xaxis")
                }
                .tag(1)
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.crop.circle.fill")
                }
                .tag(2)
        }
        .onChange(of: tasksViewModel.navigateToHome) { navigate in
            if navigate {
                selectedTab = 0
                tasksViewModel.navigateToHome = false
            }
        }
    }
}

#Preview {
    TaskMainView()
}
