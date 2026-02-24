//
//  Extension.swift
//  SomeOfCoreData
//
//  Created by user on 24.02.2026.
//

import Foundation

extension Date{
  func calculateAge() -> Int {
      let calendar = Calendar.current
      let ageComponents = calendar.dateComponents([.year], from: self, to: Date())
      return ageComponents.year ?? 0
  }
}
