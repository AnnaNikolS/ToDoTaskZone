//
//  CompletedTodayCard.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 03.09.2025.
//

import SwiftUI

struct CompletedTodayCard: View {
    // MARK: - Properties
    @EnvironmentObject var viewModel: TasksViewModel
    @Environment(\.colorScheme) var colorScheme
    
    // MARK: - Computed Properties
    private var totalTasks: Int {
        viewModel.tasksForDate(Date()).count
    }
    
    private var completedTasks: Int {
        viewModel.tasksForDate(Date()).filter { $0.completed }.count
    }
    
    private var completionPercentage: Double {
        totalTasks > 0 ? Double(completedTasks) / Double(totalTasks) : 0
    }
    
    private var motivationPhrase: String {
        // MARK: - Motivation Phrase Logic
        switch completionPercentage {
        case 0:
            return """
Not started today? 
Start now!
"""
        case 0..<0.1:
            return "Today, you’ve just begun — great start!"
        case 0.1..<0.3:
            return "You’re off to a good start today — keep going!"
        case 0.3..<0.5:
            return "Today, you’re making solid progress — don’t stop!"
        case 0.5..<0.7:
            return "Halfway there today — keep the momentum!"
        case 0.7..<0.9:
            return "Excellent effort today — you’re almost done!"
        case 0.9...1:
            return "Incredible work today — all tasks nearly complete!"
        default:
            return """
Not started today? 
Start now!
"""
        }
    }
    
    // MARK: - Body
    var body: some View {
        HStack {
            // MARK: - Left Content (Text and Button)
            VStack(alignment: .leading, spacing: 8) {
                Text(motivationPhrase)
                    .font(.title3)
                    .bold()
                    .foregroundColor(.white)
                Text("\(completedTasks)/\(totalTasks)")
                    .font(.title2)
                    .foregroundColor(.white)
                    .bold()
                Button(action: {
                    viewModel.navigateToHome = true
                }) {
                    Text("View Tasks")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(8)
                }
            }
            Spacer()
            // MARK: - Right Content (Progress Circle)
            ZStack {
                Circle()
                    .stroke(Color.white.opacity(0.25), lineWidth: 12)
                    .frame(width: 100, height: 100)
                Circle()
                    .trim(from: 0, to: CGFloat(completionPercentage))
                    .stroke(Color.white, style: StrokeStyle(lineWidth: 12, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .frame(width: 100, height: 100)
                Text(String(format: "%.0f%%", completionPercentage * 100))
                    .font(.headline)
                    .foregroundColor(.white)
                    .bold()
            }
            .padding(.trailing, 8)
        }
        .padding()
        .background(LinearGradient(
            gradient: Gradient(
                colors: [
                    Color(UIColor.pinkTZ).opacity(colorScheme == .dark ? 0.7 : 0.9),
                    Color(UIColor.pupleTZ).opacity(colorScheme == .dark ? 0.7 : 0.9),
                    Color(UIColor.blueTZ).opacity(colorScheme == .dark ? 0.7 : 0.9)
                ]
            ),
            startPoint: .bottomLeading,
            endPoint: .topTrailing
        ))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .padding(.bottom, 8)
    }
}

#Preview {
    CompletedTodayCard()
        .environmentObject(TasksViewModel())
}

