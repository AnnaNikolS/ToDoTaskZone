//
//  ToDoTaskZoneApp.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 19.07.2025.
//

import SwiftUI

@main
struct TaskZoneApp: App {
    @StateObject private var languageManager = LanguageManager()

    var body: some Scene {
        WindowGroup {
            TaskMainView()
                .environmentObject(languageManager)
                .environment(\.locale, languageManager.locale)
        }
    }
}
