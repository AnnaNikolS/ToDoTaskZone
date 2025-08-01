//
//  AboutUsView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 01.08.2025.
//

import SwiftUI

struct AboutUsView: View {
    // MARK: - Body
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    Image("iconTaskZone")
                        .resizable()
                        .frame(width: 100, height: 100)
                        .cornerRadius(24)
                        .foregroundColor(.blue)
                        .padding([.top, .bottom], 32)
                        .frame(maxWidth: .infinity)
                    Text("Task Zone")
                        .font(.largeTitle.bold())
                        .foregroundColor(.primary)
                    Text("Your assistant in organizing tasks and achieving goals.")
                        .font(.title3.weight(.medium))
                        .foregroundColor(.secondary)
                    Text("""
Task Zone is designed with one goal in mind: to help you organize your tasks and focus on what matters. We believe that proper organization is the key to success, whether it's for personal projects or work tasks.

With Task Zone, you get:
- Smart task categorization for easy planning.
- Reminders to ensure you don't forget anything.
- Goal tracking for motivation and progress.

Our mission is to make your life easier and more productive. Join those who are already managing their time with Task Zone!
""")
                    .font(.body)
                    .foregroundColor(.primary)
                    .lineSpacing(6)
                    HStack {
                        Text("Contact us: ")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        Link("support@taskzone.app", destination: URL(string: "mailto:support@taskzone.app")!)
                            .font(.subheadline.bold())
                            .foregroundColor(.blue)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 30)
            }
            .navigationTitle("About Us")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    AboutUsView()
}
