//
//  AppRouter.swift
//  SomeOfCoreData
//
//  Created by user on 23.02.2026.
//

import SwiftUI

struct AppRouter: View {
  @EnvironmentObject var navigationManager: NavigationManager
  var body: some View {
    ZStack{
      TabView(){
        BusinessView()
          .tabItem {
            Label(NavigationTab.business.rawValue, systemImage: NavigationTab.business.icon)
          }
        DepartmentView(business: nil)
          .tabItem {
            Label(NavigationTab.department.rawValue, systemImage: NavigationTab.department.icon)
          }
        
        EmployeeView(business: nil)
          .tabItem {
            Label(NavigationTab.employee.rawValue, systemImage: NavigationTab.employee.icon)
          }
      }
      NavigationPopUp()
    }
    .sheet(isPresented: filterBusiness) {
      Group {
        switch navigationManager.businessFilter {
        case .departament(let business):
          DepartmentView(business: business)
            .padding(.top)
        case .employee(let business):
          EmployeeView(business: business)
            .padding(.top)
        default:
          VStack{
            Text("Empty")
          }
        }
      }
      
    }
  }
  
  
  private var filterBusiness: Binding<Bool>{
    Binding {
      navigationManager.businessFilter != nil
    } set: { value in
      if !value{
        navigationManager.businessFilter = nil
      }
    }

  }
}


#Preview {
    AppRouter()
    .environmentObject(NavigationManager.shared)
    .environmentObject(BusinessViewModel())
}
