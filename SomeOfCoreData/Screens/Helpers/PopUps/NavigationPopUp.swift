//
//  NavigationPopUp.swift
//  SomeOfCoreData
//
//  Created by user on 23.02.2026.
//

import SwiftUI

struct NavigationPopUp: View {
  @EnvironmentObject var navigationManager:  NavigationManager
  var body: some View {
    ZStack{
      switch navigationManager.creationState {
      case .business(let business):
        Color.black.ignoresSafeArea().opacity(0.4)
          .onTapGesture {
            navigationManager.creationState = nil
          }
        BusinessCreation(business: business)
          .padding()
      case .department(let business, let department):
        Color.black.ignoresSafeArea().opacity(0.4)
          .onTapGesture {
            navigationManager.creationState = nil
          }
        DepartmentCreation(business: business, department: department)
          .padding()
      case .employee(let business, let departament, let employee):
        Color.black.ignoresSafeArea().opacity(0.4)
          .onTapGesture {
            navigationManager.creationState = nil
          }
        EmployeeCreation(business: business, department: departament, employee: employee)
          .padding()
        
      default:
        EmptyView()
      }
    }
    .animation(.easeInOut, value: navigationManager.creationState)
    }
}

#Preview {
    NavigationPopUp()
    .environmentObject(NavigationManager.shared)
}
