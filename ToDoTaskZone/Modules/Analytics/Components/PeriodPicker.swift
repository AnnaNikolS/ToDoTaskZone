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
        HStack {
            Text("Period:")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Spacer()
            Menu {
                Picker(selection: $selectedPeriod, label: EmptyView()) {
                    ForEach(Period.allCases, id: \.self) { period in
                        Text(period.displayName).tag(period)
                    }
                }
                .pickerStyle(.inline)
            } label: {
                HStack(spacing: 4) {
                    Image(systemName: "calendar")
                    Text(selectedPeriod.displayName)
                    Image(systemName: "chevron.down")
                }
                .font(.subheadline.bold())
                .foregroundColor(.primary)
            }
        }
        .padding(.horizontal)
        .padding(.top, 8)
    }
}

#Preview {
    PeriodPicker(selectedPeriod: .constant(.week))
}
