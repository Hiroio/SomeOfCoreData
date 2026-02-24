//
//  Enums.swift
//  SomeOfCoreData
//
//  Created by user on 23.02.2026.
//

import Foundation


enum NavigationTab: String, Identifiable {
  case business, department, employee
  
  var id: String{
    self.rawValue
  }
  
  var icon: String{
    switch self {
    case .business:
      "building"
    case .department:
      "suitcase"
    case .employee:
      "person"
    }
  }
}

