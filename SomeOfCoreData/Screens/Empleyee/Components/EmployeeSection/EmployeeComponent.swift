//
//  EmployeeComponent.swift
//  SomeOfCoreData
//
//  Created by user on 24.02.2026.
//

import SwiftUI

struct EmployeeComponent: View {
  @ObservedObject var employee: EmployeeEntity
    var body: some View {
      HStack{
        Text(employee.name ?? "")
          .font(.headline)
        
        if let birth = employee.dateOfBirth{
          Text("Age: \(birth.calculateAge())")
        }
        Spacer()
        Text(employee.department?.name ?? "")
          .font(.headline)
        
        Spacer()
        
        Button{
          NavigationManager.shared.creationState = .employee(business: employee.business, departament: employee.department, employee: employee)
        }label:{
          Image(systemName: "pencil")
            .padding(9)
            .foregroundStyle(.white)
            .background(
              RoundedRectangle(cornerRadius: 20)
                .fill(.blue)
            )
        }
      }
    }
}


