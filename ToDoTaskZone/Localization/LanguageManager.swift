//
//  LanguageManager.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 05.09.2025.
//

import SwiftUI

final class LanguageManager: ObservableObject {
    @Published var locale: Locale
    
    init() {
        let saved = UserDefaults.standard.string(forKey: "selectedLanguage") ?? "en"
        self.locale = Locale(identifier: saved)
    }
    
    func setLanguage(_ language: String) {
        self.locale = Locale(identifier: language)
        UserDefaults.standard.set(language, forKey: "selectedLanguage")
    }
}
