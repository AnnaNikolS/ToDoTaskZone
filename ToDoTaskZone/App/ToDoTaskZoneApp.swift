//
//  ToDoTaskZoneApp.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 19.07.2025.
//

import SwiftUI

@main
struct TaskZoneApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            TasksView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
                .environmentObject(TasksViewModel())
        }
    }
}
