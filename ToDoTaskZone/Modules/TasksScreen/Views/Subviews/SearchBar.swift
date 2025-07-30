//
//  SearchBar.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 28.07.2025.
//

import SwiftUI

struct SearchBar: View {
    // MARK: - Properties
    @Binding var text: String
    
    // MARK: - Body
    var body: some View {
        HStack {
            TextField("Search tasks", text: $text)
                .font(.title3)
                .padding(8)
            if !text.isEmpty {
                clearButton
                    .opacity(text.isEmpty ? 0 : 1)
            } else {
                magnifyingGlassIcon
            }
        }
        .background(Color(UIColor.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
    
    // MARK: - Subviews
    private var clearButton: some View {
        Button(action: clearText) {
            Image(systemName: "xmark.circle.fill")
                .foregroundColor(.gray)
                .padding(.trailing, 8)
        }
    }
    
    private var magnifyingGlassIcon: some View {
        Image(systemName: "magnifyingglass")
            .foregroundColor(.gray)
            .padding(.trailing, 8)
    }
    
    // MARK: - Private Methods
    private func clearText() {
        text = ""
        UIApplication.shared.sendAction(
            #selector(UIResponder.resignFirstResponder),
            to: nil,
            from: nil,
            for: nil
        )
    }
}

#Preview {
    SearchBar(text: .constant("task"))
}
