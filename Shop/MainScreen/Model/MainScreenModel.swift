//
//  MainScreenModel.swift
//  Shop
//
//  Created by Тарас Шапаренко on 05.09.2025.
//
import SwiftUI
import Foundation

struct SimpleItem: Identifiable {
    let id = UUID()
    let imageName: String?
    let title: String
    let isButton: Bool   
    
    init(imageName: String? = nil, title: String, isButton: Bool = false) {
        self.imageName = imageName
        self.title = title
        self.isButton = isButton
    }
}


