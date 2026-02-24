//
//  BusinessCard.swift
//  JustPlayingAround
//
//  Created by user on 23.02.2026.
//

import SwiftUI

struct BusinessCard: View {
  @EnvironmentObject var navigationManager: NavigationManager
  @State private var isCreating: Bool = false
  @ObservedObject var business: BusinessEntity
    var body: some View {
      VStack(spacing: 0){
      HStack(alignment: .top){
        Image(systemName: business.icon ?? "building")
            .font(.system(size: 50).bold())
            .padding()
        VStack{
          Text(business.name ?? "")
            .font(.title2.bold())
            .frame(maxWidth: .infinity, alignment: .topLeading)
          HStack{
            Text("Departments:")
            Spacer()
            Text("\(business.departments?.allObjects.count ?? 0)")
          }.foregroundStyle(.indigo)
          
          HStack{
            Text("Employees:")
            Spacer()
            Text("\(business.employees?.allObjects.count ?? 0)")
          }
          .foregroundStyle(.brown)
        }
          }
          HStack{
            Button{
              if isCreating{
                navigationManager.creationState = .department(business, department: nil)
              }else{
                navigationManager.businessFilter = .departament(business: business)
              }
            }label:{
              HStack{
                Text("Departments")
                Image(systemName: isCreating ? "plus" : "chevron.forward")
              }
                .padding(8)
                .background(
                  RoundedRectangle(cornerRadius: 15)
                    .fill(isCreating ? .green : .blue)
                )
            }
            
            Button{
              if isCreating{
                navigationManager.creationState = .employee(business: business, departament: nil, employee: nil)
              }else{
                navigationManager.businessFilter = .employee(business: business)
              }
            }label:{
              HStack{
                Text("Employees")
                Image(systemName: isCreating ? "plus" : "chevron.forward")
              }
                .padding(8)
                .background(
                  RoundedRectangle(cornerRadius: 15)
                    .fill(isCreating ? .green : .blue)
                )
            }
            
            Spacer()
            
            Button{
              withAnimation(){
                isCreating.toggle()
              }
            }label:{
              Image(systemName: "plus")
                .rotationEffect(Angle(degrees: isCreating ? 135 : 0))
                .padding(8)
                .background(
                  RoundedRectangle(cornerRadius: 10)
                    .fill(isCreating ? .red : .green)
                )
                .animation(.linear, value: isCreating)
            }
            
            
          }
          .foregroundStyle(.white)
          .animation(.easeInOut, value: isCreating)
        }
      .foregroundStyle(.black)
        
      .padding()
      
      .frame(maxWidth: .infinity)
      .background(
        RoundedRectangle(cornerRadius: 15)
          .fill(.white)
          .shadow(radius: 5)
      )
      .overlay(alignment: .topTrailing){
        Button{
          NavigationManager.shared.creationState = .business(business)
        }label:{
          Image(systemName: "pencil")
            .foregroundStyle(.green)
            .font(.title2)
            .padding(8)
            .background(
              RoundedRectangle(cornerRadius: 25)
                .fill(.white)
                .shadow(radius: 5)
            )
            .offset(x: 10, y: -10)
        }
      }
    }
}

#Preview {
  BusinessView()
    .environmentObject(NavigationManager.shared)
    .environmentObject(BusinessViewModel())
}
