//
//  TapBar.swift
//  Shop
//
//  Created by Тарас Шапаренко on 05.09.2025.
//
import SwiftUI

// MARK: - MainTabView
struct MainTabView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                MainView()
                    .navigationBarBackButtonHidden(true)
            }
            .tabItem {
                Image("Gift1")
                Text("Gifts")
            }
            .tag(0)
            
            Text("Gifts Screen")
                .tabItem {
                    Image("Gift2")
                    Text("Gifts")
                }
                .tag(1)
            
            Text("Gift Screen")
                .tabItem {
                    Image("Events")
                    Text("Events")
                }
                .tag(2)
            
            Text("Events Screen")
                .tabItem {
                    Image("Cart")
                    Text("Cart")
                }
                .tag(3)
            
            Text("Cart Screen")
                .tabItem {
                    Image("Profile")
                    Text("Profile")
                }
                .tag(4)
        }
        .accentColor(.red)
    }
}
