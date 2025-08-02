//
//  TransparentBlurView.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 02.08.2025.
//

import SwiftUI

struct TransparentBlurView: UIViewRepresentable {
    var removeAllFilters: Bool = false
    func makeUIView(context: Context) -> some UIVisualEffectView {
        let view = UIVisualEffectView(effect: UIBlurEffect(style: .systemUltraThinMaterial))
        
        return view
    }
    func updateUIView(_ uiView: UIViewType, context: Context) {
        DispatchQueue.main.async {
            if let backDropLayer = uiView.layer.sublayers?.first {
                if removeAllFilters {
                    backDropLayer.filters = []
                } else {
                    backDropLayer.filters?.removeAll { filter in
                        String(describing: filter) != "gaussianBlur"
                    }
                }
            }
        }
    }
}

#Preview {
    TransparentBlurView()
}
