//
//  EmployeeCreation.swift
//  SomeOfCoreData
//
//  Created by user on 23.02.2026.
//

import SwiftUI

struct EmployeeCreation: View {
  @EnvironmentObject var vm: BusinessViewModel
  @State private var name: String = ""
  @State private var dateOfBirth: Date? = nil
  @State private var selectedBusiness: BusinessEntity? = nil
  @State private var selectedDepartament: DepartmentEntity? = nil
  @State private var isEditing = false
  
  let business: BusinessEntity?
  let department: DepartmentEntity?
  let employee: EmployeeEntity?
  
  var body: some View {
      VStack(spacing: 15){
        Text("Employee \(isEditing ? "Editing" : "Creation")")
          .font(.title2.bold())
          .frame(maxWidth: .infinity)
          .overlay(alignment: .trailing){
            Button{NavigationManager.shared.creationState = nil }label:{
              Image(systemName: "xmark")
                .font(.title2)
                .foregroundStyle(.black)
            }
          }
          .padding()
        
        EmployeeCreationBasic(name: $name, dateOfBirth: birthBinding)
        
        EmployeeRelationship(selectedBusiness: $selectedBusiness, selectedDepartment: $selectedDepartament, businesses: filterBusiness(), departments: filterDepartments())
          
        
        Button{
          if isEditing{
            if let id = employee?.id{
              vm.editEmployee(id: id, name: name, dateOfBirth: dateOfBirth, business: selectedBusiness, department: selectedDepartament)
            }
          }else{
            vm.createEmployee(name: name, dateOfBirth: dateOfBirth, business: selectedBusiness, department: selectedDepartament)
          }
        }label:{
          Text(isEditing ? "Save" : "Create")
            .frame(maxWidth: .infinity)
            .padding()
            .foregroundStyle(.white)
            .background(
              RoundedRectangle(cornerRadius: 15)
                .fill(name.isEmpty ? .gray : .green)
            )
        }
        .zIndex(-1)
        .padding(.top)
        .disabled(name.isEmpty)
        .opacity(name.isEmpty ? 0.5 : 1)
        }
      .padding()
      .background(
        RoundedRectangle(cornerRadius: 15)
          .fill(.white)
      )
      .onAppear{
        if let business, let department{
          selectedBusiness = business
          selectedDepartament = department
        }
        isEditing = editingCheck()
      }
    }
  
  func editingCheck() -> Bool{
    guard let employee else {return false}
    name = employee.name ?? ""
    dateOfBirth = employee.dateOfBirth
    return true
  }
  
  func filterBusiness() -> [BusinessEntity]{
    if let selectedDepartament{
      return vm.businesses.filter({$0.departments?.contains(selectedDepartament) ?? false})
    }else{
     return vm.businesses
    }
  }
  
  func filterDepartments() -> [DepartmentEntity]{
    if let selectedBusiness{
      return vm.departaments.filter({$0.business?.contains(selectedBusiness) ?? false})
    }else{
     return vm.departaments
    }
  }
  
  private var birthBinding: Binding<Date> {
      Binding(
          get: { dateOfBirth ?? Date() },
          set: { dateOfBirth = $0 }
      )
  }
}

#Preview {
  EmployeeCreation(business: nil, department: nil, employee: nil)
    .environmentObject(BusinessViewModel())
}
