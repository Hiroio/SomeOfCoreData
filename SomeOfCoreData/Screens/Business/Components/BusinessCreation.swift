//
//  BusinessCreation.swift
//  SomeOfCoreData
//
//  Created by user on 23.02.2026.
//

import SwiftUI

struct BusinessCreation: View {
  @EnvironmentObject var vm: BusinessViewModel
  @State private var selectedDepartaments: [DepartmentEntity] = []
  @State private var name = ""
  @State private var selectedIcon = "building"
  @State private var isEditing = false
  
//  TODO: Editing
  let business: BusinessEntity?
    var body: some View {
      VStack(spacing: 15){
        Text("Business \(isEditing ? "Editing" : "Creation")")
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
          IconSelector(selectedIcon: $selectedIcon, icons: IconLibrary.business)
        }
        
          Menu(selectedDepartaments.first?.name ?? "Select Departaments") {
            if vm.departaments.isEmpty{
              Text("No Departaments")
            }else{
              ForEach(vm.departaments){item in
                Button{
                  handleDepartament(departament: item)
                }label:{
                  HStack{
                    Text(item.name ?? "")
                    Image(systemName: selectedDepartaments.contains(item) ? "circle.inset.filled" : "circle")
                  }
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
            if let id = business?.id{
              vm.editBusiness(id: id, name: name, icon: selectedIcon, departaments: selectedDepartaments)
            }
          }else{
            vm.createBusiness(name: name, icon: selectedIcon, departaments: selectedDepartaments)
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
          name = business.name ?? ""
          selectedIcon = business.icon ?? ""
          selectedDepartaments = business.departments?.allObjects as? [DepartmentEntity] ?? []
          isEditing = true
        }
      }
    }
  
  func handleDepartament(departament: DepartmentEntity){
    if selectedDepartaments.contains(departament){
      selectedDepartaments.removeAll(where: {$0 == departament})
    }else{
      selectedDepartaments.append(departament)
    }
  }
}

#Preview {
    BusinessCreation(business: nil)
    .environmentObject(BusinessViewModel())
}
