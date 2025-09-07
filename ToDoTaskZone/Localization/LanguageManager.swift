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
        
        let code = Locale(identifier: saved).language.languageCode?.identifier ?? "ru"
        
        self.locale = Locale(identifier: code)
    }
    
    func setLanguage(_ language: String) {
        UserDefaults.standard.set(language, forKey: "selectedLanguage")
        self.locale = Locale(identifier: language)
        NotificationCenter.default.post(name: .languageChanged, object: nil)
    }
    
    static var currentBundle: Bundle {
        let saved = UserDefaults.standard.string(forKey: "selectedLanguage") ?? Locale.preferredLanguages.first ?? "ru"
        let code = Locale(identifier: saved).language.languageCode?.identifier ?? "ru"
        
        if let path = Bundle.main.path(forResource: code, ofType: "lproj"),
           let bundle = Bundle(path: path) {
            return bundle
        }
        return Bundle.main
    }
}
