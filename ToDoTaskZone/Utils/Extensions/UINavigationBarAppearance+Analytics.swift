//
//  UINavigationBarAppearance+Analytics.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 11.08.2025.
//

import UIKit

extension UINavigationBarAppearance {
    static func setupAnalyticsNavigationBarAppearance() {
        let appearance = UINavigationBarAppearance()
        appearance.backgroundEffect = UIBlurEffect(style: .systemUltraThinMaterial)
        UINavigationBar.appearance().standardAppearance = appearance
        
        let exposedAppearance = UINavigationBarAppearance()
        exposedAppearance.backgroundEffect = .none
        exposedAppearance.shadowColor = .clear
        UINavigationBar.appearance().scrollEdgeAppearance = exposedAppearance
    }
}
