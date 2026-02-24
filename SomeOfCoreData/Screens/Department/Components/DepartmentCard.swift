//
//  DepartmentCard.swift
//  JustPlayingAround
//
//  Created by user on 23.02.2026.
//

import SwiftUI

struct DepartmentCard: View {
  @ObservedObject var department: DepartmentEntity
  var body: some View {
    HStack{
      Image(systemName: department.icon ?? "suitcase")
        .font(.system(size: 50).bold())
        .padding()
      VStack(alignment: .leading){
          Text(department.name ?? "")
            .font(.title2.bold())
        Text("Employees : \(department.employees?.count ?? 0)")
          .font(.headline)
      Spacer()
        Button{
          NavigationManager.shared.creationState = .department(nil, department: department)
        }label:{
          Image(systemName: "pencil")
            .frame(maxWidth: .infinity)
            .font(.headline)
            .foregroundStyle(.white)
            .padding(8)
            .background(
              RoundedRectangle(cornerRadius: 20)
                .fill(.blue)
            )
        }
      }
      Spacer()
    }
    .padding()
    .frame(maxWidth: .infinity)
    .background(
      RoundedRectangle(cornerRadius: 15)
        .fill(.white)
        .shadow(radius: 5)
    )
  }
}

#Preview {
  DepartmentView(business: nil)
    .environmentObject(BusinessViewModel())
}
