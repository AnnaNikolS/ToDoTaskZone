//
//  PeriodPicker.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 13.08.2025.
//

import SwiftUI

struct PeriodPicker: View {
    @Binding var selectedPeriod: Period
    
    var body: some View {
        Picker("Period", selection: $selectedPeriod) {
            ForEach(Period.allCases, id: \.self) { period in
                Text(period.displayName)
                    .tag(period)
            }
        }
        .pickerStyle(.segmented)
        .padding(.horizontal)
        .padding(.top, 8)
    }
}

#Preview {
    PeriodPicker(selectedPeriod: .constant(.week))
}
