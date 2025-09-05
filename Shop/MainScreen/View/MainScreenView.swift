//
//  MainView.swift
//  Shop
//
//  Created by Тарас Шапаренко on 04.09.2025.
//
//


//
//  MainView.swift
//  Shop
//

//
//  MainView.swift
//  Shop
//
//  Created by Тарас Шапаренко on 04.09.2025.
//

import SwiftUI

// MARK: - Constants
private enum Constants {
    static let backgroundColor = Color(red: 239/255, green: 243/255, blue: 255/255)
    
    enum Texts {
        static let deliverTo = "Deliver to"
        static let searchPlaceholder = "Search"
        static let newScent = "NEW SCENT COMING SOON"
    }
    
    enum Images {
        static let usa = "USA"
        static let gifts = "GIFTS"
        static let soon = "Soon"
        static let call = "Call"
        static let flowers = "Flowers"
        static let duh = "Duh"
        static let parf = "Parf"
        static let popular = "Popular"
        static let mixed = "Mixed"
        static let thank = "Thank"
        static let showAll = "Show all"
        static let selected = "Selected"
        static let box1 = "Box1"
        static let box2 = "Box2"
    }
    
    enum Colors {
        static let redBanner = Color(red: 186/255, green: 67/255, blue: 71/255)
        static let blueBanner = Color(red: 184/255, green: 192/255, blue: 215/255)
        static let textColor = Color(red: 1/255, green: 12/255, blue: 45/255)
    }
}

// MARK: - Main View
struct MainView: View {
    @StateObject var viewModel = MainScreenViewModel()
    @State private var searchText = ""
    
    var body: some View {
        NavigationStack {
            ZStack {
                Constants.backgroundColor
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 0) {
                        // MARK: Header
                        HStack {
                            Text(Constants.Texts.deliverTo)
                                .font(.custom("inter", size: 17))
                                .multilineTextAlignment(.trailing)
                                .padding(.leading, 100)
                            
                            Image(Constants.Images.usa)
                            
                            Menu {
                                Button("USA") { }
                                Button("Canada") { }
                                Button("UK") { }
                            } label: {
                                HStack(spacing: 4) {
                                    Text("USD")
                                        .font(.custom("inter", size: 17))
                                        .foregroundColor(.black)
                                    Image(systemName: "chevron.down")
                                        .font(.system(size: 12, weight: .semibold))
                                        .foregroundColor(.black)
                                }
                            }
                        }
                        .padding(.leading, 80)
                        
                        // MARK: Logo + Search
                        HStack {
                            Image(Constants.Images.gifts)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 73, height: 45)
                                .padding(.leading, 20)
                            
                            Spacer()
                            
                            HStack {
                                Image(systemName: "magnifyingglass")
                                    .foregroundColor(.gray)
                                    .padding(.leading, 7)
                                
                                TextField(Constants.Texts.searchPlaceholder, text: $searchText)
                                    .font(.custom("inter", size: 17))
                                    .padding(.leading, 5)
                            }
                            .frame(width: 110, height: 42)
                            .background(Color.white)
                            .cornerRadius(16)
                            .padding(.trailing, 25)
                            .padding(.top, 13)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top, 22)
                        
                        // MARK: Banners
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: -6) {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Constants.Colors.redBanner)
                                        .frame(width: 350, height: 150)
                                    
                                    HStack {
                                        VStack(alignment: .leading, spacing: 17) {
                                            Image(Constants.Images.soon)
                                                .resizable()
                                                .frame(width: 176, height: 64)
                                            
                                            Button(action: {}) {
                                                Image(Constants.Images.call)
                                                    .resizable()
                                                    .frame(width: 118, height: 32)
                                            }
                                        }
                                        .padding(.leading, 20)
                                        
                                        Image(Constants.Images.flowers)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 147)
                                    }
                                    .padding(.horizontal, 12)
                                }
                                
                                ZStack {
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Constants.Colors.blueBanner)
                                        .frame(width: 350, height: 150)
                                    
                                    HStack {
                                        Image(Constants.Images.duh)
                                            .resizable()
                                            .frame(width: 150, height: 120)
                                            .cornerRadius(15)
                                        
                                        Spacer()
                                        
                                        VStack(alignment: .trailing, spacing: 17) {
                                            Text(Constants.Texts.newScent)
                                                .font(.custom("inter", size: 20))
                                                .foregroundColor(.brown)
                                                .frame(width: 170, height: 54)
                                            
                                            Button(action: {}) {
                                                Image(Constants.Images.call)
                                                    .resizable()
                                                    .frame(width: 118, height: 32)
                                            }
                                        }
                                    }
                                    .padding(.horizontal, 12)
                                }
                            }
                            .padding(.horizontal, 10)
                        }
                        .padding(.top, 10)
                        
                        // MARK: Simple Items
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 20) {
                                ForEach(viewModel.items) { item in
                                    if item.isButton {
                                        Button(action: {}) {
                                            Text(item.title)
                                                .foregroundColor(Constants.Colors.textColor)
                                                .font(.custom("Inter", size: 16))
                                                .frame(width: 80, height: 80)
                                                .cornerRadius(12)
                                                .multilineTextAlignment(.center)
                                        }
                                    } else {
                                        VStack(spacing: 5) {
                                            if let imageName = item.imageName {
                                                Image(imageName)
                                                    .scaledToFit()
                                                    .frame(width: 80, height: 80)
                                                    .cornerRadius(10)
                                            }
                                            Text(item.title)
                                                .foregroundColor(Constants.Colors.textColor)
                                                .font(.custom("Inter", size: 12))
                                                .multilineTextAlignment(.center)
                                                .lineLimit(nil)
                                                .fixedSize(horizontal: false, vertical: true)
                                        }
                                    }
                                }
                            }
                            .padding(.leading, 16)
                        }
                        .padding(.top, 16)
                        
                        // MARK: - Rectangle Section
                        VStack(spacing: 20) {
                            Button(action: {}) {
                                Image(Constants.Images.selected)
                                    .frame(width: 145, height: 32)
                                    .cornerRadius(23)
                            }
                            .padding(.top, 16)
                            
                            HStack(spacing: 10) {
                                createMenu(selected: $viewModel.selected1, options: viewModel.options1)
                                createMenu(selected: $viewModel.selected2, options: viewModel.options2)
                                createMenu(selected: $viewModel.selected3, options: viewModel.options3)
                            }
                            
                            HStack(spacing: 16) {
                                ZStack(alignment: .topTrailing) {
                                    Image(Constants.Images.box1)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 150, height: 150)
                                        .cornerRadius(10)
                                    
                                    Button(action: {
                                        viewModel.isBox1Favorite.toggle()
                                    }) {
                                        Image(systemName: viewModel.isBox1Favorite ? "heart.fill" : "heart")
                                            .frame(width: 24, height: 24)
                                            .foregroundColor(viewModel.isBox1Favorite ? .red : .white)
                                            .padding(6)
                                            .background(Color.white.opacity(0.7))
                                            .clipShape(Circle())
                                    }
                                    .padding(6)

                                }
                                
                                ZStack(alignment: .topTrailing) {
                                    Image(Constants.Images.box2)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 150, height: 150)
                                        .cornerRadius(10)
                                    
                                    Button(action: {
                                        viewModel.isBox2Favorite.toggle()
                                    }) {
                                        Image(systemName: viewModel.isBox2Favorite ? "heart.fill" : "heart")
                                            .frame(width: 24, height: 24)
                                            .foregroundColor(viewModel.isBox2Favorite ? .red : .white)
                                            .padding(6)
                                            .background(Color.white.opacity(0.7))
                                            .clipShape(Circle())
                                    }
                                    .padding(6)

                                }
                            }
                            




                            
                            Spacer()
                        }
                        .frame(maxWidth: .infinity)
                        .background(Color.white)
                        .cornerRadius(16)
                        .padding(.horizontal, 16)
                        .padding(.top, 10)
                        .padding(.bottom, 10)


                    }
                }
            }
            .navigationBarBackButtonHidden()
        }
    }
    
    // MARK: - Create Menu
    private func createMenu(selected: Binding<String>, options: [String]) -> some View {
        Menu {
            ForEach(options, id: \.self) { option in
                Button(option) { selected.wrappedValue = option }
            }
        } label: {
            HStack {
                Text(selected.wrappedValue)
                    .font(.custom("inter", size: 14))
                    .foregroundColor(.black)
                Image(systemName: "chevron.down")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(.black)
                
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background(Constants.backgroundColor)
            .cornerRadius(23)
        }
    }
}

// MARK: - Preview
#Preview {
    MainView()
}

