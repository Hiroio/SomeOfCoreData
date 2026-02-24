//
//  SomeOfCoreDataApp.swift
//  SomeOfCoreData
//
//  Created by user on 23.02.2026.
//

import SwiftUI

@main
struct SomeOfCoreDataApp: App {
  @StateObject private var bVM = BusinessViewModel()
  @StateObject private var navManager = NavigationManager.shared
    var body: some Scene {
        WindowGroup {
            AppRouter()
            .environmentObject(bVM)
            .environmentObject(navManager)
        }
    }
}
