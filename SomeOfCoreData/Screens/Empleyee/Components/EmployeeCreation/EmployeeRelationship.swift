//
//  EmployeeRelationship.swift
//  SomeOfCoreData
//
//  Created by user on 24.02.2026.
//

import SwiftUI

struct EmployeeRelationship: View {
  @Binding var selectedBusiness: BusinessEntity?
  @Binding var selectedDepartment: DepartmentEntity?
  let businesses: [BusinessEntity]
  let departments: [DepartmentEntity]
    var body: some View {
      VStack{
        Menu(selectedBusiness?.name ?? "Select Business") {
            ForEach(businesses){item in
              Button{
                selectedBusiness = item
              }label:{
                HStack{
                  Text(item.name ?? "")
                  Image(systemName: selectedBusiness == item ? "circle.inset.filled" : "circle")
                }
              }
            }
          }
          .tint(.black)
          .padding()
          .frame(maxWidth: .infinity)
          .background(
            RoundedRectangle(cornerRadius: 15)
              .fill(.gray.opacity(0.3))
          )

        Menu(selectedDepartment?.name ?? "Select Department") {
            ForEach(departments){item in
              Button{
                selectedDepartment = item
              }label:{
                HStack{
                  Text(item.name ?? "")
                  Image(systemName: selectedDepartment == item ? "circle.inset.filled" : "circle")
                }
              }
            }
          }
          .tint(.black)
          .padding()
          .frame(maxWidth: .infinity)
          .background(
            RoundedRectangle(cornerRadius: 15)
              .fill(.gray.opacity(0.3))
          )
      }
    }
}

