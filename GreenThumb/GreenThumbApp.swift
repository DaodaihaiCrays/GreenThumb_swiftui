//
//  GreenThumbApp.swift
//  GreenThumb
//
//  Created by DaiDaiHai on 25/4/26.
//

import SwiftUI
import SwiftData


@main
struct GreenThumbApp: App {
    var body: some Scene {
        WindowGroup {
            VegetableTabBarScreen()
                .modelContainer(for: [Vegetable.self, MyGardenVegetable.self, Note.self])
        }
    }
}
