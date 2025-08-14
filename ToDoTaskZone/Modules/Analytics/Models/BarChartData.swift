//
//  BarChartData.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 13.08.2025.
//

import Foundation

struct BarChartData: Identifiable, Equatable {
    let id = UUID()
    let date: Date         // ключевая дата бара (для оси X)
    let value: Int         // количество выполненных задач
    let startDate: Date    // начало периода бара
    let endDate: Date      // конец периода бара
}
