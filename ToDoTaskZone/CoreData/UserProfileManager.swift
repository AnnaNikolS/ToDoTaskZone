//
//  UserProfileManager.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 31.07.2025.
//

import Foundation
import CoreData
import SwiftUI

final class UserProfileManager: ObservableObject {
    // MARK: - Properties
    static let shared = UserProfileManager()
    private let context = PersistenceController.shared.container.viewContext
    @Published var profile: UserEntity?
    
    // MARK: - Initializer
    init() {
        fetchOrCreateProfile()
    }
    
    // MARK: - Methods
    func fetchOrCreateProfile() {
        let request: NSFetchRequest<UserEntity> = UserEntity.fetchRequest()
        request.fetchLimit = 1
        
        if let existing = try? context.fetch(request).first {
            self.profile = existing
        } else {
            let newProfile = UserEntity(context: context)
            newProfile.id = UUID()
            newProfile.name = "Unknown"
            newProfile.avatarImage = nil
            try? context.save()
            self.profile = newProfile
        }
    }
    
    func updateName(_ name: String) {
        profile?.name = name
        try? context.save()
    }
    
    func updateAvatar(_ data: Data?) {
        guard let profile = profile else { return }
        profile.avatarImage = data
        try? context.save()
        self.profile = profile
    }
}
