//
//  String+Extension.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 07.09.2025.
//

import Foundation

extension String {
    var localized: String {
        NSLocalizedString(self, bundle: LanguageManager.currentBundle, comment: "")
    }
    
    func localized(with arguments: CVarArg...) -> String {
        String(format: NSLocalizedString(self, bundle: LanguageManager.currentBundle, comment: ""), arguments: arguments)
    }
}
