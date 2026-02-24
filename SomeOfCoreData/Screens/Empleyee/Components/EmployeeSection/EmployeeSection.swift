//
//  EmployeeSection.swift
//  SomeOfCoreData
//
//  Created by user on 23.02.2026.
//

import SwiftUI

struct EmployeeSection: View {
  let department: DepartmentEntity?
  let employees: [EmployeeEntity]
    var body: some View {
        VStack{
          HStack{
            Text(department?.name ?? "UnEmployeed")
              .font(.title2.bold())
              
            Image(systemName: department?.icon ?? "suitcase")
              .font(.title3.bold())
            
            Spacer()
            Button{
              NavigationManager.shared.creationState = .employee(business: nil, departament: department, employee: nil)
            }label:{
              Image(systemName: "plus")
                .foregroundStyle(.white)
                .padding(8)
                .background(RoundedRectangle(cornerRadius: 10).fill(.green))
            }
          }
          Rectangle()
            .frame(height: 2)
          ScrollView{
            if employees.isEmpty{
              Text("Nobody works here")
                .frame(maxWidth: .infinity)
            }
            VStack{
              ForEach(employees){item in
                EmployeeComponent(employee: item)
                  .padding(5)
                  .background(
                    RoundedRectangle(cornerRadius: 20)
                      .fill(.gray.opacity(0.3))
                  )
              }
            }
          }
          .padding(2)
        }
        .padding()
        .frame(minHeight: 100, maxHeight: 250)
        .fixedSize(horizontal: false, vertical: true)
        .background(
          RoundedRectangle(cornerRadius: 15)
            .stroke(.black, lineWidth: 3)
        )
        .padding(.horizontal, 5)
    }

}


