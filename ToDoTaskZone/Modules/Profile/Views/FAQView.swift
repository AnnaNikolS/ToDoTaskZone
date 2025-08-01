//
//  FAQView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 01.08.2025.
//

import SwiftUI

struct FAQView: View {
    let faqs = [
        ("How do I create a task?", "Tap the '+' button on the main screen and fill in the details."),
        ("Can I use the app offline?", "Yes, all tasks are stored locally and synced when you're online."),
        ("How to set a priority?", "When creating/editing a task, choose one of the priority levels."),
        ("Is my data synced?", "If you're logged in with iCloud, your data syncs automatically across devices."),
        ("Can I create custom categories?", "Yes, go to task creation and select 'Add new category'.")
    ]
    
    var body: some View {
        List {
            ForEach(faqs, id: \.0) { question, answer in
                DisclosureGroup(question) {
                    Text(answer)
                        .font(.body)
                        .padding(.vertical, 4)
                }
            }
        }
        .navigationTitle("FAQ")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    FAQView()
}
