//
//  DepartmentCreation.swift
//  SomeOfCoreData
//
//  Created by user on 23.02.2026.
//

import SwiftUI

struct DepartmentCreation: View {
  @EnvironmentObject var vm: BusinessViewModel
  @State private var name: String = ""
  @State private var selectedIcon = ""
  @State private var selectedBusinesses: [BusinessEntity] = []
  @State private var isEditing: Bool = false
  
//  TODO: EDITING/CREATING
  let business: BusinessEntity?
  let department: DepartmentEntity?
  
    var body: some View {
      VStack(spacing: 15){
        Text("Department \(isEditing ? "Editing" : "Creation")")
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
        HStack(spacing: 10){
          TextField("Name", text: $name)
            .padding()
            .background(
              RoundedRectangle(cornerRadius: 15)
                .fill(.gray.opacity(0.2))
                .shadow(radius: 2)
            )
          IconSelector(selectedIcon: $selectedIcon, icons: IconLibrary.departament)
        }
        
          Menu(selectedBusinesses.first?.name ?? "Select Business") {
            ForEach(vm.businesses){item in
              Button{
                handleBusiness(business: item)
              }label:{
                HStack{
                  Text(item.name ?? "")
                  Image(systemName: selectedBusinesses.contains(item) ? "circle.inset.filled" : "circle")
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
          .zIndex(-1)
          
        
        Button{
          if isEditing{
            if let id = department?.id{
              vm.editDepartament(id: id, name: name, icon: selectedIcon, business: selectedBusinesses)
            }
          }else{
            vm.createDepartament(name: name, icon: selectedIcon, business: selectedBusinesses)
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
        if let business{
          selectedBusinesses.append(business)
        }
        isEditing = checkDepartment()
      }
    }
  func checkDepartment() -> Bool{
    guard let department else{ return false }
    
    name = department.name ?? ""
    selectedBusinesses = department.business?.allObjects as? [BusinessEntity] ?? []
    selectedIcon = department.icon ?? ""
    
    return true
  }
  
  func handleBusiness(business: BusinessEntity){
    if selectedBusinesses.contains(business){
      selectedBusinesses.removeAll(where: {$0 == business})
    }else{
      selectedBusinesses.append(business)
    }
  }
}

#Preview {
  DepartmentCreation(business: nil, department: nil)
    .environmentObject(BusinessViewModel())
}
