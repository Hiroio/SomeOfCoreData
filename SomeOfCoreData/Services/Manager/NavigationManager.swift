//
//  NavigationManager.swift
//  SomeOfCoreData
//
//  Created by user on 23.02.2026.
//

import SwiftUI
import Combine

final class NavigationManager: ObservableObject{
  static let shared = NavigationManager()
  
  @Published var creationState: creationEnum? = nil
  @Published var businessFilter: filterEnum? = nil
  
}


enum creationEnum: Equatable{
  case business(_: BusinessEntity?), department(_: BusinessEntity?, department: DepartmentEntity?), employee(business: BusinessEntity?, departament: DepartmentEntity?, employee: EmployeeEntity?)
}


enum filterEnum: Equatable{
  case departament(business: BusinessEntity?), employee(business: BusinessEntity?)
}
