//
//  CoreDataManager.swift
//  JustPlayingAround
//
//  Created by user on 23.02.2026.
//

import Foundation
import CoreData

//BusinessEntity
//DeprtmentEntity
//EmployeeEntity

final class CoreDataManager{
  
  static let shared = CoreDataManager()
  
  let container: NSPersistentContainer
  let viewContext: NSManagedObjectContext
  
  private init() {
    container = NSPersistentContainer(name: "CoreDataContainer")
    container.loadPersistentStores { description, error in
      if let error{
        print("Failed to load store with error: \(error.localizedDescription)")
      }else{
        print("Store successfully loaded")
      }
    }
    self.viewContext = container.viewContext
  }
  
  
  func saveContext() {
    do{
      try viewContext.save()
    }catch{
      print("Failed to save \(error.localizedDescription)")
    }
  }
}
