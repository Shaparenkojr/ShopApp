//
//  ShopApp.swift
//  Shop
//
//  Created by Тарас Шапаренко on 04.09.2025.
//
import SwiftUI
import FirebaseCore

@main
struct ShopApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @StateObject var authViewModel = AuthViewModel()

    var body: some Scene {
        WindowGroup {
            if authViewModel.isLoggedIn {
                MainTabView() // 
            } else {
                AutorizationView()
                    .environmentObject(authViewModel)
            }
        }
    }
}




