//
//  VegetableTabBarScreen.swift
//  GreenThumb
//
//  Created by DaiDaiHai on 25/4/26.
//

import SwiftUI

struct VegetableTabBarScreen: View {
    
    @State private var vegetables: [Vegetable] = []
    
    private var pests: [Pest] {
        
        let allPests = vegetables.flatMap { $0.pests ?? [] }
        
        return Array(Set(allPests.map { $0.name.lowercased() }))
            .compactMap { name in
                allPests.first { $0.name.lowercased() == name }
        }
        
    }
    
    var body: some View {
        TabView {
            
            NavigationStack {
                VegetableListScreen(vegetables: vegetables)
            }.tabItem {
                    Image(systemName: "leaf")
                    Text("Vegetables")
                }
            
            NavigationStack {
                MyGardenScreen()
            }.tabItem {
                    Image(systemName: "house")
                    Text("My Garden")
                }
            
            NavigationStack {
                PestListScreen(pests: pests)
            }.tabItem {
                    Image(systemName: "ladybug")
                    Text("Pests")
                }
            
        }.task {
            do {
                let client = VegetableHTTPClient()
                vegetables = try await client.fetchVegetables()
            } catch {
                print(error.localizedDescription)
            }
        }
    }
}

//#Preview(traits: .sampleData) {
//    VegetableTabBarScreen()
//}
