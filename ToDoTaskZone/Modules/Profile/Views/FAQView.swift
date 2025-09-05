//
//  FAQView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 01.08.2025.
//

import SwiftUI

struct FAQView: View {
    let faqs: [(question: LocalizedStringKey, answer: LocalizedStringKey)] = [
        ("faq_q1", "faq_a1"),
        ("faq_q2", "faq_a2"),
        ("faq_q3", "faq_a3"),
        ("faq_q4", "faq_a4"),
        ("faq_q5", "faq_a5"),
        ("faq_q6", "faq_a6"),
        ("faq_q7", "faq_a7")
    ]
    var body: some View {
        List {
            ForEach(faqs.indices, id: \.self) { index in
                let question = faqs[index].question
                let answer = faqs[index].answer
                DisclosureGroup(question) {
                    Text(answer)
                        .font(.body)
                        .padding(.vertical, 4)
                }
            }
        }
        .navigationTitle("FAQ")
        .navigationBarTitleDisplayMode(.inline)
        .scrollIndicators(.hidden)
    }
}

#Preview {
    FAQView()
}
