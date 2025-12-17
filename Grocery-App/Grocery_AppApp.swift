//
//  Grocery_AppApp.swift
//  Grocery-App
//
//  Created by students on 17/12/25.
//

import SwiftUI
import SwiftData

@main
struct Grocery_AppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Item.self)
        }
    }
}
