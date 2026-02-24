//
//  BusinessView.swift
//  JustPlayingAround
//
//  Created by user on 23.02.2026.
//

import SwiftUI


struct BusinessView: View {
  @EnvironmentObject var vm: BusinessViewModel
  @State private var textFieldText = ""
  var body: some View {
    VStack{
      Text("Businesses")
        .font(.title2.bold())
        .fontDesign(.serif)
      HStack{
        //          MARK: - SEARCH + CREATION
        Image(systemName: "magnifyingglass")
        TextField("Business Name..", text: $textFieldText)
          .padding()
          .background(Color.gray.opacity(0.3))
          .cornerRadius(20)
        
        Button{
          NavigationManager.shared.creationState = .business(nil)
        }label:{
          Image(systemName: "plus")
            .font(.title2)
            .padding(10)
            .foregroundStyle(.white)
            .background(
              RoundedRectangle(cornerRadius: 15)
                .fill(.green)
                .shadow(radius: 5)
            )
        }
        
      }.padding(.horizontal, 5)
      
      //        MARK: LIST OF BUSINESSES
      if vm.businesses.isEmpty{
        VStack{
          Spacer()
          Image(systemName: "xmark.rectangle.portrait")
            .font(.system(size: 120))
          Text("No Businesses")
            .font(.largeTitle)
          Spacer()
        }
      }else{
        ScrollView{
          ForEach(filterData()){ business in
            BusinessCard(business: business)
          }
          .padding()
        }
      }
    }
    
  }
  
  func filterData() -> [BusinessEntity]{
    if textFieldText.count >= 3 {
      return vm.businesses.filter({$0.name?.contains(textFieldText) ?? false})
    }else{
      return vm.businesses
    }
    
  }
}

#Preview {
  BusinessView()
    .environmentObject(BusinessViewModel())
    .environmentObject(NavigationManager.shared)
}
