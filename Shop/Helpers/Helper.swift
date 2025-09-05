//
//  Helper.swift
//  Shop
//
//  Created by Тарас Шапаренко on 04.09.2025.
//
import SwiftUI

extension View {
    func rootViewController() -> UIViewController {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let root = windowScene.windows.first?.rootViewController else {
            fatalError("No root view controller found")
        }
        return root
    }
}

