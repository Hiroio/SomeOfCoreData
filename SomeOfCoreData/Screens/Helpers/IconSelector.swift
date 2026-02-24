//
//  IconSelector.swift
//  SomeOfCoreData
//
//  Created by user on 23.02.2026.
//

import SwiftUI

struct IconSelector: View {
  @Binding var selectedIcon: String
  @State private var isPresented: Bool = false
  @Environment(\.dismiss) var dismiss
  
  let icons: [String]
  let columns = [GridItem(.adaptive(minimum: 45))]
  
  var body: some View {
      VStack(alignment: .leading, spacing: 15) {
          ZStack(alignment: .bottomLeading){
              ZStack{
                  Image(systemName: selectedIcon == "" ? "circle.square.fill" : selectedIcon)
                      .font(.title3)
                      .padding()
                      .onTapGesture {
                          isPresented.toggle()
                      }
                      .frame(alignment: .trailing)
                      .foregroundStyle(.black)
              }
              .background(
                  RoundedRectangle(cornerRadius: 20)
                    .fill(.white)
                    .shadow(radius: 5)
              )
              .overlay(
                  RoundedRectangle(cornerRadius: 15)
                      .stroke(.black.opacity(0.7), lineWidth: 2)
              )
              .overlay(alignment: .bottom) {
                  Group{
                      if isPresented{
                          ScrollView {
                              VStack(spacing: 25) {
                                iconGrid(title: "Basic", icons: icons)
                              }
                              .padding()
                          }
                          .frame(width: 250, height: 200)
                          .background(
                              RoundedRectangle(cornerRadius: 20)
                                .fill(Color.white)
                                .shadow(radius: 5)
                          )
                          .overlay {
                              RoundedRectangle(cornerRadius: 20)
                              .stroke(.black.opacity(0.7), lineWidth: 2)
                          }
                          .offset(x: -100, y: 200)
                          .transition(.asymmetric(
                              insertion: .scale(scale: 0.1, anchor: .bottom).combined(with: .opacity),
                                              removal: .opacity
                                          ))
                      }
                  }
                  .zIndex(10)
              }
          }
          .animation(.easeInOut, value: isPresented)
      }

  }
  
  @ViewBuilder
  func iconGrid(title: String, icons: [String]) -> some View {
      VStack(alignment: .leading, spacing: 10) {
          LazyVGrid(columns: columns, spacing: 12) {
              ForEach(icons, id: \.self) { icon in
                  ZStack {
                      Image(systemName: icon)
                          .font(.system(size: 20))
                          .frame(width: 45, height: 45)
                          .background(selectedIcon == icon ? Color.gray.opacity(0.5) : Color.white.opacity(0.9999))
                          .foregroundColor(selectedIcon == icon ? .black : .black.opacity(0.7))
                          .cornerRadius(12)
                          .onTapGesture {
                            selectedIcon = icon
                            isPresented = false
                          }
                  }
              }
          }
      }
  }
}

#Preview {
  
  IconSelector(selectedIcon: .constant(""), icons: IconLibrary.departament)
}
