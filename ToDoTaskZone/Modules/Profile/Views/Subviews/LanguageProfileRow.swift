//
//  LanguageProfileRow.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 07.09.2025.
//

import SwiftUI

struct LanguageProfileRow: View, Identifiable {
    let id = UUID()
    @EnvironmentObject var languageManager: LanguageManager
    
    private var selectedLanguage: Binding<String> {
        Binding(
            get: {
                let saved = UserDefaults.standard.string(forKey: "selectedLanguage")
                    ?? Locale.preferredLanguages.first
                    ?? "ru"
                return Locale(identifier: saved).language.languageCode?.identifier ?? "ru"
            },
            set: { newValue in
                languageManager.setLanguage(newValue)
            }
        )
    }
    
    var body: some View {
        HStack {
            RadialGradientIcons(systemName: "globe", startRadius: 5, endRadius: 25)
                .frame(width: 20, height: 20)
                .scaledToFit()
            Text("language".localized)
                .foregroundColor(Color(.legendTextColor))
                .padding(.leading, 4)
            Spacer()
            Picker("", selection: selectedLanguage) {
                Text("english".localized).tag("en")
                Text("russian".localized).tag("ru")
            }
            .pickerStyle(.menu)
            .tint(.gray)
            .fixedSize()
        }
        .padding([.leading, .top, .bottom])
        .padding(.trailing, 4)
        .frame(height: 54)
        .background(Color(.secondarySystemBackground).opacity(0.7))
        .cornerRadius(10)
    }
}
