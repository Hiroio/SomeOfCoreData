//
//  EmployeeView.swift
//  SomeOfCoreData
//
//  Created by user on 23.02.2026.
//

import SwiftUI

struct EmployeeView: View {
  @EnvironmentObject var vm: BusinessViewModel
  
  let business: BusinessEntity?
    var body: some View {
      VStack{
        Text("Employees")
          .font(.title2.bold())
          .fontDesign(.serif)
          .frame(maxWidth: .infinity)
          .overlay(alignment: .trailing){
            Button{
              NavigationManager.shared.creationState = .employee(business: nil, departament: nil, employee: nil)
            }label:{
              Image(systemName: "plus")
                .font(.title2)
                .foregroundStyle(.white)
                .padding(10)
                .background(
                  RoundedRectangle(cornerRadius: 15)
                    .fill(.green)
                )
            }
          }
          .padding(.horizontal)
        ForEach(departaments){department in
          EmployeeSection(department: department, employees: filteringEmployee(department: department))
        }
        
        EmployeeSection(department: nil, employees: filteringEmployee(department: nil))
      }
      .frame(maxHeight: .infinity, alignment: .top)
    }
  
  
  func filteringEmployee(department: DepartmentEntity?) -> [EmployeeEntity]{
    vm.employees.filter({ $0.department == department })
  }
  
  
  private var departaments: [DepartmentEntity]{
    if let business{
      return vm.departaments.filter({$0.business?.contains(business) ?? false})
    }
    return vm.departaments
  }
}

#Preview {
    EmployeeView(business: nil)
    .environmentObject(BusinessViewModel())
}
