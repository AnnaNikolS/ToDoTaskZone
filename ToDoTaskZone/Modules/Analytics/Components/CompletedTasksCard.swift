//
//  CompletedTasksCard.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 06.08.2025.
//

import SwiftUI

struct CompletedTasksCard: View {
    // MARK: - Properties
    let completedCount: Int
    let totalCount: Int
    @State private var progress: CGFloat = 0
    
    // MARK: - Body
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "checkmark.seal.fill")
                    .foregroundColor(.blue)
                    .font(.title2)
                Text("Completed Tasks")
                    .font(.title3)
                    .bold()
                    .foregroundColor(Color(UIColor.legendTextColor))
                Spacer()
                HStack {
                    Image(systemName: "chevron.forward.circle.fill")
                        .font(.title2)
                }
                .foregroundStyle(Color(.systemGray2))
            }
            
            Text("\(completedCount) of \(totalCount) tasks")
                .font(.headline)
                .foregroundColor(.secondary)
            
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.gray.opacity(0.2))
                        .frame(height: 12)
                    Capsule()
                        .fill(
                            LinearGradient(
                                gradient: Gradient(
                                    colors: [Color(UIColor.blueTZ), Color(UIColor.pupleTZ)]
                                ),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: geo.size.width, height: 12)
                        .mask(
                            HStack(spacing: 0) {
                                Rectangle()
                                    .frame(width: progress * geo.size.width, height: 12)
                                Spacer(minLength: 0)
                            }
                        )
                }
            }
            .frame(height: 12)
            
            Text("\(Int(progress * 100))% completed")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
        .padding()
        .background(Color(UIColor.cardColor))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .onAppear {
            animateProgress()
        }
    }
    
    private func calculateProgress() -> CGFloat {
        totalCount > 0 ? CGFloat(completedCount) / CGFloat(totalCount) : 0
    }
    
    private func animateProgress() {
        progress = 0
        withAnimation(.easeOut(duration: 1.0)) {
            progress = calculateProgress()
        }
    }
}

#Preview {
    CompletedTasksCard(completedCount: 8, totalCount: 10)
}
