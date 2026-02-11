//
//  SmartShopApp.swift
//  SmartShop
//
//  Created by Sophia kim on 2026-02-11.
//

import SwiftUI
import CoreData

@main
struct SmartShopApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
