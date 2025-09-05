//
//  AppSettingsView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 05.09.2025.
//

import SwiftUI

struct AppSettingsView: View {
    @EnvironmentObject var languageManager: LanguageManager
    private let availableLanguages = ["en", "ru"]
    
    var body: some View {
        List {
            Section(header: Text("language")) {
                ForEach(availableLanguages, id: \.self) { language in
                    Button {
                        languageManager.setLanguage(language)
                    } label: {
                        HStack {
                            Text(language == "en" ? "english" : "russian")
                            Spacer()
                            if languageManager.locale.identifier == language {
                                Image(systemName: "checkmark")
                                    .foregroundColor(.blue)
                            }
                        }
                    }
                }
            }
        }
        .navigationTitle(Text("app_settings"))
        .id(languageManager.locale.identifier)
    }
}

#Preview {
    let manager = LanguageManager()
    return NavigationView {
        AppSettingsView()
            .environment(\.locale, manager.locale)
            .environmentObject(manager)
    }
}
