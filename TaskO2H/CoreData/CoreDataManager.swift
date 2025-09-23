//
//  CoreDataManager.swift
//  TaskO2H
//
//  Created by Purti Buha on 14/09/25.
//

import Foundation
import CoreData
import UIKit

class CoreDataManager {
    
    static let shared = CoreDataManager()
    let container: NSPersistentContainer

    private init() {
        container = NSPersistentContainer(name: "TaskO2H")
        container.loadPersistentStores { _, error in
            if let error = error {
                print("❌ Core Data load error: \(error)")
            }
        }
    }

    var context: NSManagedObjectContext { container.viewContext }
    
//    func saveImageItem(_ item: User, image: UIImage? = nil) {
//        let entity = ImageEntity(context: context)
//        entity.id = Int64(item.id)
//        entity.url = item.image
//        if let img = image {
//            entity.imageData = img.pngData()
//        }
//        saveContext()
//    }
    
    func saveImageItem(_ item: GalleryModel, image: UIImage? = nil, context: NSManagedObjectContext? = nil) {
        let ctx = context ?? self.context
        
        // 🔎 Check if user already exists by id
        let fetchRequest: NSFetchRequest<ImageEntity> = ImageEntity.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %d", Int64(item.id))
        fetchRequest.fetchLimit = 1
        
        if let existing = try? ctx.fetch(fetchRequest).first {
            // ✅ Update existing entity
            existing.url = item.image
            if let img = image {
                existing.imageData = img.pngData()
            }
        } else {
            // ➕ Insert new entity
            let entity = ImageEntity(context: ctx)
            entity.id = Int64(item.id)
            entity.url = item.image
            if let img = image {
                entity.imageData = img.pngData()
            }
        }
        
        do {
            try ctx.save()
        } catch {
            print("❌ Failed to save CoreData: \(error)")
        }
    }

    
    func fetchImages() -> [GalleryModel] {
        let request: NSFetchRequest<ImageEntity> = ImageEntity.fetchRequest()
        let results = (try? context.fetch(request)) ?? []
        
        // Convert CoreData entity → User model
        return results.map { entity in
            GalleryModel(image: entity.url ?? "", id: entity.id)
        }
    }


    private func saveContext() {
        if context.hasChanges {
            do { try context.save() }
            catch { print("❌ Save error: \(error)") }
        }
    }
    
}
