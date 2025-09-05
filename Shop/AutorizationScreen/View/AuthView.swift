//
//  ContentView.swift
//  Shop
//
//  Created by Тарас Шапаренко on 04.09.2025.
//

import SwiftUI
import FirebaseAuth

// MARK: - Constants
private enum Constants {
    static let backgroundColor = Color(red: 239/255, green: 243/255, blue: 255/255, opacity: 1)
}

struct AutorizationView: View {
    @EnvironmentObject var authViewModel: AuthViewModel

    private var termsText: Text {
        let baseColor = Color(red: 58/255, green: 58/255, blue: 58/255)
        let a = Text("By continuing, you agree to Assetsy’s \n")
            .font(.custom("inter", size: 11))
            .foregroundColor(baseColor)
        let b = Text("Terms of Use")
            .font(.custom("inter", size: 11))
            .foregroundColor(.blue)
            .underline()
        let c = Text(" and ")
            .font(.custom("inter", size: 11))
            .foregroundColor(baseColor)
        let d = Text("Privacy Policy")
            .font(.custom("inter", size: 11))
            .foregroundColor(.blue)
            .underline()
        return a + b + c + d
    }

    var body: some View {
        NavigationStack {
            ZStack {
                Constants.backgroundColor
                    .ignoresSafeArea()

                GeometryReader { geometry in
                    let width = geometry.size.width
                    let height = geometry.size.height

                    VStack {
                        // MARK: - Header
                        Button { } label: {
                            Text("Skip")
                                .font(.custom("inter", size: 17))
                                .multilineTextAlignment(.trailing)
                                .padding(.leading, 300)
                                .foregroundColor(Color(red: 1/255, green: 12/255, blue: 45/255))
                        }

                        Image("Welcome")
                            .padding(.top, height < 700 ? 20 : 11)
                            .frame(width: 239, height: 45)
                            .padding(.trailing, 240)

                        Text("Enter your phone number. We will send you an SMS \nwith a confirmation code to this number.")
                            .font(.custom("inter", size: 14))
                            .foregroundColor(Color(red: 117/255, green: 126/255, blue: 154/255))
                            .multilineTextAlignment(.leading)
                            .frame(width: 358, alignment: .leading)
                            .padding(.top, 30)

                        // MARK: - Images & Buttons
                        ZStack {
                            Image("Vector")
                            Image("rose")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 171, height: 285)
                                .padding(.bottom, 150)

                            VStack(spacing: 20) {
                                Button {
                                    authViewModel.signInWithApple()
                                } label: {
                                    Image("Apple")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 362, height: 56)
                                        .padding(.top, 60)
                                }
                                .buttonStyle(PlainButtonStyle())

                                Button {
                                    Task {
                                        await authViewModel.signInWithGoogle(presenting: rootViewController())
                                    }
                                } label: {
                                    Image("Google")
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 362, height: 56)
                                }
                                .buttonStyle(PlainButtonStyle())

                                termsText
                                    .multilineTextAlignment(.center)
                                    .frame(width: 358)
                            }
                            .padding(.top, 270)
                        }
                        .padding(.bottom, 82)
                    }
                    .frame(width: width, height: height)
                }
            }
        }
        .onAppear {
            if Auth.auth().currentUser != nil {
                authViewModel.isLoggedIn = true
            }
        }
    }
}

#Preview {
    AutorizationView()
        .environmentObject(AuthViewModel())
}

