//
//  PersistenceController.swift
//  ToDoTaskZone
//
//  Created by Анна Сосницкая on 28.07.2025.
//

import Foundation
import CoreData

struct PersistenceController {
    static let shared = PersistenceController()

    static var preview: PersistenceController = {
        let controller = PersistenceController(inMemory: true)
        let viewContext = controller.container.viewContext

        let sampleTask = TaskEntity(context: viewContext)
        sampleTask.id = UUID()
        sampleTask.title = "Preview Task"
        sampleTask.details = "This is a sample task for preview"
        sampleTask.date = Date()
        sampleTask.priority = .low
        sampleTask.category = .notSelected
        sampleTask.completed = false

        do {
            try viewContext.save()
        } catch {
            let nsError = error as NSError
            fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
        }

        return controller
    }()

    let container: NSPersistentContainer

    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "TaskZoneModel")
        if inMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }

        container.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Ошибка инициализации Core Data: \(error)")
            }
        }
    }
}
