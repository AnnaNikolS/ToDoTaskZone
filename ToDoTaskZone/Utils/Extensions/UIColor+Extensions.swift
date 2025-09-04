//
//  UIColor+Extensions.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 29.07.2025.
//

import UIKit

extension UIColor {
    static var legendTextColor: UIColor {
        if #available(iOS 13.0, *) {
            return UIColor { traitCollection in
                return traitCollection.userInterfaceStyle == .dark ? UIColor.white : UIColor.black
            }
        } else {
            return UIColor.black
        }
    }
    
    static var cardColor: UIColor {
        if #available(iOS 13.0, *) {
            return UIColor { traitCollection in
                return traitCollection.userInterfaceStyle == .dark ? UIColor.secondarySystemBackground : UIColor.systemBackground
            }
        } else {
            return UIColor.systemBackground
        }
    }
    
    static var backgroundAnalytics: UIColor {
        if #available(iOS 13.0, *) {
            return UIColor { traitCollection in
                return traitCollection.userInterfaceStyle == .dark ? UIColor.black : UIColor.secondarySystemBackground
            }
        } else {
            return UIColor.black
        }
    }
    
    static var gradientIndigoColor: UIColor {
        if #available(iOS 13.0, *) {
            return UIColor { traitCollection in
                return traitCollection.userInterfaceStyle == .dark ? UIColor.brightIndigo.withAlphaComponent(0.4) : UIColor.brightIndigo.withAlphaComponent(0.7)
            }
        } else {
            return UIColor.brightIndigo.withAlphaComponent(0.4)
        }
    }
}
