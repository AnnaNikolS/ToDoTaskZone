//
//  FAQView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 01.08.2025.
//

import SwiftUI

struct FAQView: View {
    let faqs = [
        ("How are task priorities calculated?", "Priorities are based on the Eisenhower Matrix: 'High' for urgent and important, 'Core' for important but not urgent, 'Quick' for urgent but not important, and 'Low' for neither urgent nor important."),
        ("How to add a new task?", "Click the "+" button on the main screen in the upper right corner, enter the data and save."),
        ("How can I view tasks from another day?", "On the Home screen, select a date on the calendar to see tasks for that day. Tap the arrow in the top right corner to expand to a monthly view."),
        ("What do the dots under dates in the calendar mean?", "No dot means no tasks were added. A white dot indicates uncompleted tasks, while a green dot shows all tasks for that day are done."),
        ("How is my streak calculated?", "Your streak grows if you complete at least one task daily. It resets to zero if you miss a day with no completions."),
        ("Why don’t I see cards comparing missed/completed tasks with the previous period?", "These cards won’t appear if no data exists for the previous period."),
        ("Where can I check my current task completion percentage?", "Go to the Analytics screen to see your completed tasks and today’s completion percentage.")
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
