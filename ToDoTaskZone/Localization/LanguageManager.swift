//
//  LanguageManager.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 05.09.2025.
//

import SwiftUI
import Combine

final class LanguageManager: ObservableObject {
    @Published var locale: Locale
    
    init() {
        let preferred = Locale.preferredLanguages.first ?? "ru"
        let saved = UserDefaults.standard.string(forKey: "selectedLanguage") ?? preferred
        self.locale = Locale(identifier: saved)
    }
    
    func setLanguage(_ language: String) {
        UserDefaults.standard.set(language, forKey: "selectedLanguage")
        self.locale = Locale(identifier: language)
        NotificationCenter.default.post(name: .languageChanged, object: nil)
    }
    
    static var currentBundle: Bundle {
        let lang = UserDefaults.standard.string(forKey: "selectedLanguage") ?? Locale.preferredLanguages.first ?? "ru"
        if let path = Bundle.main.path(forResource: lang, ofType: "lproj"),
           let bundle = Bundle(path: path) {
            return bundle
        }
        return Bundle.main
    }
}
