//
//  DepartmentView.swift
//  JustPlayingAround
//
//  Created by user on 23.02.2026.
//

import SwiftUI
import Combine
import CoreData

struct DepartmentView: View {
  @EnvironmentObject private var vm: BusinessViewModel
  
  @State private var textFieldText = ""
  
  let business: BusinessEntity?
    var body: some View {
      VStack{
        Text("Departaments")
          .font(.title2.bold())
          .fontDesign(.serif)
        HStack{
          Image(systemName: "magnifyingglass")
          TextField("Department name...", text: $textFieldText)
            .padding()
            .background(
              RoundedRectangle(cornerRadius: 15)
                .fill(.gray.opacity(0.3))
            )
          
          Button {
            NavigationManager.shared.creationState = .department(nil, department: nil)
          } label: {
            Image(systemName: "plus")
              .font(.headline)
              .foregroundStyle(.white)
              .padding(8)
              .background(
                RoundedRectangle(cornerRadius: 15)
                  .fill(.green)
              )
          }

        }.padding(10)
        
        
        ScrollView{
          if departaments.isEmpty{
            VStack{
              Image(systemName: "xmark.seal")
                .font(.system(size: 120))
              Text("No Departments")
                .font(.largeTitle)
            }
            .frame(maxHeight: .infinity)
          }else{
            VStack{
              ForEach(departaments){ department in
                DepartmentCard(department: department)
              }
            }
            .padding()
          }
        }
      }
    }
  
  
  private var departaments: [DepartmentEntity]{
    if let business{
      return vm.departaments.filter({$0.business?.contains(business) ?? false})
    }
    return vm.departaments
  }
}

#Preview {
    DepartmentView(business: nil)
    .environmentObject(BusinessViewModel())
}
