//
//  MainScreenViewModel.swift
//  Shop
//
//  Created by Тарас Шапаренко on 05.09.2025.
//
import SwiftUI
import Foundation
class MainScreenViewModel: ObservableObject {
    @Published var items: [SimpleItem] = [
        SimpleItem(imageName: "Parf", title: "Best Choice\n"),
        SimpleItem(imageName: "Popular", title: "New Popular \n Arrivals"),
        SimpleItem(imageName: "Mixed", title: "Mixed Flowers\n"),
        SimpleItem(imageName: "Thank", title: "Thank You\n"),
        SimpleItem(title: "Show all", isButton: true)
    ]
    
    @Published var selected1 = "Giftboxes"
    @Published var selected2 = "For Her"
    @Published var selected3 = "Popular"
    
    let options1 = ["Option 1", "Option 2", "Option 3"]
    let options2 = ["Option 1", "Option 2", "Option 3"]
    let options3 = ["Option 1", "Option 2", "Option 3"]
    
    @Published var isBox1Favorite = false
    @Published var isBox2Favorite = false
    
}



