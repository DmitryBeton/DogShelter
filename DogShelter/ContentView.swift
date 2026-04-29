//
//  ContentView.swift
//  DogShelter
//
//  Created by Дмитрий Чалов on 29.04.2026.
//

import SwiftData
import SwiftUI

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \ShelterAnimal.name) private var animals: [ShelterAnimal]

    var body: some View {
        TabView {
            NavigationStack {
                HomeView(animals: animals)
            }
            .tabItem {
                Label("Главная", systemImage: "house")
            }

            NavigationStack {
                CatalogView(animals: animals)
            }
            .tabItem {
                Label("Питомцы", systemImage: "pawprint")
            }

            NavigationStack {
                HelpView()
            }
            .tabItem {
                Label("Помочь", systemImage: "heart")
            }

            NavigationStack {
                ShelterInfoView()
            }
            .tabItem {
                Label("Инфо", systemImage: "info.circle")
            }

            NavigationStack {
                AdminView()
            }
            .tabItem {
                Label("Админ", systemImage: "person.crop.circle.badge.checkmark")
            }
        }
        .tint(AppTheme.brown)
        .task {
            seedAnimalsIfNeeded()
        }
    }

    private func seedAnimalsIfNeeded() {
        guard animals.isEmpty else { return }

        for animal in ShelterSeedData.animals {
            modelContext.insert(animal)
        }

        try? modelContext.save()
    }
}

#Preview {
    ContentView()
        .modelContainer(for: ShelterAnimal.self, inMemory: true)
}
