//
//  PlaceholderView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 30.07.2025.
//

import SwiftUI

struct PlaceholderView: View {
    let title: String

    var body: some View {
        VStack {
            Spacer()
            Text(title)
                .font(.largeTitle.bold())
                .foregroundColor(.white)
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .background(Color.black.ignoresSafeArea())
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
