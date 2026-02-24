//
//  BusinessViewModel.swift
//  SomeOfCoreData
//
//  Created by user on 23.02.2026.
//

import Foundation
import CoreData
import Combine


class BusinessViewModel: ObservableObject{
  @Published var businesses: [BusinessEntity] = []
  @Published var departaments: [DepartmentEntity] = []
  @Published var employees: [EmployeeEntity] = []
  
  let manager = CoreDataManager.shared
  
  init() {
    fetch()
  }
  
  func fetch(){
    self.fetchBusinesses()
    self.fetchDepartaments()
    self.fetchEmployee()
  }
  
  func fetchBusinesses(){
    let request = NSFetchRequest<BusinessEntity>(entityName: "BusinessEntity")
    request.sortDescriptors = [NSSortDescriptor(keyPath: \BusinessEntity.name, ascending: true)]
    
    if let result = try? manager.viewContext.fetch(request){
      self.businesses = result
    }else{
      print("Failed to fetch")
    }
  }
  
  
  func fetchDepartaments(){
    let request = NSFetchRequest<DepartmentEntity>(entityName: "DepartmentEntity")
    request.sortDescriptors = [NSSortDescriptor(keyPath: \DepartmentEntity.name, ascending: true)]
    
    if let result = try? manager.viewContext.fetch(request){
      self.departaments = result
    }else{
      print("Failed to fetch")
    }
  }
  
  func fetchEmployee(){
    let request = NSFetchRequest<EmployeeEntity>(entityName: "EmployeeEntity")
    request.sortDescriptors = [NSSortDescriptor(keyPath: \EmployeeEntity.name, ascending: true)]
    
    if let result = try? manager.viewContext.fetch(request){
      self.employees = result
    }else{
      print("Failed to fetch")
    }
  }
  
  func createBusiness(name: String, icon: String, departaments: [DepartmentEntity]){
    let newBussines = BusinessEntity(context: manager.viewContext)
    newBussines.name = name
    newBussines.icon = icon
    newBussines.id = UUID()
    newBussines.departments = NSSet(array: departaments)
    
    saveContext()

  }
  
  func createDepartament(name: String, icon: String, business: [BusinessEntity]){
    let newDepartament = DepartmentEntity(context: manager.viewContext)
    newDepartament.id = UUID()
    newDepartament.name = name
    newDepartament.icon = icon
    newDepartament.business = NSSet(array: business)
    
    saveContext()
  }
  
  func createEmployee(name: String, dateOfBirth: Date?, business: BusinessEntity?, department: DepartmentEntity?){
    let newEmployee = EmployeeEntity(context: manager.viewContext)
    newEmployee.id = UUID()
    newEmployee.name = name
    newEmployee.dateOfBirth = dateOfBirth
    newEmployee.dateJoined = Date()
    newEmployee.department = department
    newEmployee.business = business
    
    saveContext()
  }
  
  func saveContext() {
    manager.saveContext()
    NavigationManager.shared.creationState = nil
    DispatchQueue.main.asyncAfter(deadline: .now()+0.5){
      self.fetch()
    }
  }
}

// MARK: Editing
extension BusinessViewModel{
  func editBusiness(id: UUID, name: String, icon: String, departaments: [DepartmentEntity]){
    if let newBussines = businesses.first(where: {$0.id == id}){
      newBussines.name = name
      newBussines.icon = icon
      newBussines.id = UUID()
      newBussines.departments = NSSet(array: departaments)
    }
    
    manager.saveContext()
    NavigationManager.shared.creationState = nil
    DispatchQueue.main.asyncAfter(deadline: .now()+0.2){
      self.fetchBusinesses()
    }
  }
  
  func editDepartament(id: UUID, name: String, icon: String, business: [BusinessEntity]){
    if let departament = departaments.first(where: {$0.id == id}){
      departament.name = name
      departament.icon = icon
      departament.business = NSSet(array: business)
    }
    
    manager.saveContext()
    NavigationManager.shared.creationState = nil
    DispatchQueue.main.asyncAfter(deadline: .now()+0.2){
      self.fetchDepartaments()
    }
  }
  
  func editEmployee(id: UUID, name: String, dateOfBirth: Date?, business: BusinessEntity?, department: DepartmentEntity?){
    if let employee = employees.first(where: {$0.id == id}){
      employee.name = name
      employee.dateOfBirth = dateOfBirth
      employee.dateJoined = Date()
      employee.department = department
      employee.business = business
    }
    
    manager.saveContext()
    NavigationManager.shared.creationState = nil
    DispatchQueue.main.asyncAfter(deadline: .now()+0.2){
      self.fetchEmployee()
    }
  }
}
