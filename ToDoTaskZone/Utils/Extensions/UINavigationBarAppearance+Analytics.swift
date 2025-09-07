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
        
        if let descriptor = UIFont.systemFont(ofSize: 34, weight: .bold).fontDescriptor.withDesign(.rounded) {
            let roundedLargeFont = UIFont(descriptor: descriptor, size: 34)
            appearance.largeTitleTextAttributes[.font] = roundedLargeFont
        }
        if let descriptor = UIFont.systemFont(ofSize: 17, weight: .semibold).fontDescriptor.withDesign(.rounded) {
            let roundedInlineFont = UIFont(descriptor: descriptor, size: 17)
            appearance.titleTextAttributes[.font] = roundedInlineFont
        }
        
        UINavigationBar.appearance().standardAppearance = appearance
        
        let exposedAppearance = UINavigationBarAppearance()
        exposedAppearance.backgroundEffect = .none
        exposedAppearance.shadowColor = .clear
        
        if let descriptor = UIFont.systemFont(ofSize: 34, weight: .bold).fontDescriptor.withDesign(.rounded) {
            let roundedLargeFont = UIFont(descriptor: descriptor, size: 34)
            exposedAppearance.largeTitleTextAttributes[.font] = roundedLargeFont
        }
        if let descriptor = UIFont.systemFont(ofSize: 17, weight: .semibold).fontDescriptor.withDesign(.rounded) {
            let roundedInlineFont = UIFont(descriptor: descriptor, size: 17)
            exposedAppearance.titleTextAttributes[.font] = roundedInlineFont
        }
        
        UINavigationBar.appearance().scrollEdgeAppearance = exposedAppearance
    }
}
