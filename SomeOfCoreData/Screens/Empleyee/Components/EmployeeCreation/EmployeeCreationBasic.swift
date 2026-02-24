//
//  EmployeeCreationBasic.swift
//  SomeOfCoreData
//
//  Created by user on 24.02.2026.
//

import SwiftUI

struct EmployeeCreationBasic: View {
  @Binding var name: String
  @Binding var dateOfBirth: Date
    var body: some View {
      TextField("Name", text: $name)
        .padding()
        .background(
          RoundedRectangle(cornerRadius: 15)
            .fill(.gray.opacity(0.2))
            .shadow(radius: 2)
        )
    
    DatePicker("Date of Birth", selection: $dateOfBirth, displayedComponents: .date)
    }
}
