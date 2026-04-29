//
//  DogShelterApp.swift
//  DogShelter
//
//  Created by Дмитрий Чалов on 29.04.2026.
//

import SwiftUI
import SwiftData

@main
struct DogShelterApp: App {
    init() {
        AppTheme.applyNavigationAppearance()
    }

    private static let storeURL: URL = {
        URL.applicationSupportDirectory
            .appending(path: "DogShelter")
            .appending(path: "DogShelter-v2.store")
    }()

    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            ShelterAnimal.self,
        ])
        let modelConfiguration = ModelConfiguration("DogShelter", schema: schema, url: storeURL)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            resetPrototypeStore(at: storeURL)

            do {
                return try ModelContainer(for: schema, configurations: [modelConfiguration])
            } catch {
                fatalError("Could not create SwiftData container: \(error)")
            }
        }
    }()

    private static func resetPrototypeStore(at url: URL) {
        let fileManager = FileManager.default
        try? fileManager.createDirectory(at: url.deletingLastPathComponent(), withIntermediateDirectories: true)

        for suffix in ["", "-shm", "-wal"] {
            try? fileManager.removeItem(at: URL(filePath: url.path + suffix))
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
