//
//  Comparable+Clamped.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 11.08.2025.
//

import Foundation

extension Comparable {
    func clamped(to r: ClosedRange<Self>) -> Self {
        let min = r.lowerBound, max = r.upperBound
        return self < min ? min : (max < self ? max : self)
    }
}
