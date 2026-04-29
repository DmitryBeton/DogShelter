//
//  CatalogViews.swift
//  DogShelter
//
//  Created by Codex on 29.04.2026.
//

import SwiftData
import SwiftUI

struct CatalogView: View {
    let animals: [ShelterAnimal]
    @Query(sort: \ShelterAnimal.name) private var storedAnimals: [ShelterAnimal]
    @State private var selectedSpecies: AnimalSpecies?
    @State private var searchText = ""
    @State private var onlyUrgent = false
    @State private var onlyAvailable = true

    private var sourceAnimals: [ShelterAnimal] {
        animals.isEmpty ? storedAnimals : animals
    }

    private var filteredAnimals: [ShelterAnimal] {
        sourceAnimals.filter { animal in
            let matchesSpecies = selectedSpecies == nil || animal.species == selectedSpecies
            let matchesUrgency = !onlyUrgent || animal.isUrgent
            let matchesAvailability = !onlyAvailable || animal.isAvailable
            let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)
            let matchesSearch = query.isEmpty
                || animal.name.localizedCaseInsensitiveContains(query)
                || animal.tagsText.localizedCaseInsensitiveContains(query)
                || animal.shortDescription.localizedCaseInsensitiveContains(query)

            return matchesSpecies && matchesUrgency && matchesAvailability && matchesSearch
        }
    }

    var body: some View {
        List {
            Section {
                Picker("Вид", selection: Binding(
                    get: { selectedSpecies?.rawValue ?? "Все" },
                    set: { selectedSpecies = AnimalSpecies(rawValue: $0) }
                )) {
                    Text("Все").tag("Все")
                    ForEach(AnimalSpecies.allCases) { species in
                        Text(species.pluralTitle).tag(species.rawValue)
                    }
                }
                .pickerStyle(.segmented)

                Toggle("Только срочные", isOn: $onlyUrgent)
                Toggle("Только ищут дом", isOn: $onlyAvailable)
            }

            Section {
                if filteredAnimals.isEmpty {
                    ContentUnavailableView("Ничего не найдено", systemImage: "magnifyingglass")
                } else {
                    ForEach(filteredAnimals) { animal in
                        NavigationLink {
                            AnimalDetailView(animal: animal)
                        } label: {
                            CatalogRow(animal: animal)
                        }
                    }
                }
            }
        }
        .scrollContentBackground(.hidden)
        .background(AppTheme.softPanel)
        .searchable(text: $searchText, prompt: "Имя, характер, тег")
        .navigationTitle("Питомцы")
    }
}

struct AnimalDetailView: View {
    let animal: ShelterAnimal

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                RemoteImage(urlString: animal.photoURL, imageData: animal.photoData)
                    .frame(height: 310)
                    .clipShape(RoundedRectangle(cornerRadius: 8))

                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text(animal.name)
                            .font(.largeTitle.bold())
                            .foregroundStyle(AppTheme.brown)

                        Spacer()

                        if animal.isUrgent {
                            Label("Срочно", systemImage: "exclamationmark.heart")
                                .font(.caption.bold())
                                .foregroundStyle(AppTheme.darkBrown)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 6)
                                .background(AppTheme.softAccent)
                                .clipShape(Capsule())
                        }
                    }

                    Text(animal.shortDescription)
                        .font(.body)
                        .foregroundStyle(AppTheme.secondaryText)

                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 140), spacing: 10)], spacing: 10) {
                        FactTile(title: "Возраст", value: animal.ageText, icon: "calendar")
                        FactTile(title: "Пол", value: animal.sex, icon: "person.2")
                        FactTile(title: "Рост", value: animal.size.isEmpty ? "не указан" : animal.size, icon: "ruler")
                        FactTile(title: "В приюте", value: animal.shelterSince.isEmpty ? "уточняется" : animal.shelterSince, icon: "house")
                    }

                    if let birthDate = animal.birthDate {
                        Label("Дата рождения: \(birthDate.formatted(date: .numeric, time: .omitted))", systemImage: "birthday.cake")
                            .font(.subheadline)
                            .foregroundStyle(AppTheme.secondaryText)
                    }

                    Text("История")
                        .font(.title3.bold())
                        .foregroundStyle(AppTheme.primaryText)
                        .padding(.top, 6)

                    Text(animal.story)
                        .font(.body)
                        .foregroundStyle(AppTheme.primaryText)

                    if !animal.tags.isEmpty {
                        FlowLayout(items: animal.tags)
                    }

                    if animal.medicalDocumentData != nil || !animal.medicalDocumentURL.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Справки и документы")
                                .font(.title3.bold())
                            RemoteImage(urlString: animal.medicalDocumentURL, imageData: animal.medicalDocumentData)
                                .frame(height: 220)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                    }

                    Link(destination: URL(string: "https://vk.me/club38877901")!) {
                        Label("Хочу взять питомца", systemImage: "message")
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    .padding(.top, 8)
                }
                .panel()
            }
            .padding(16)
        }
        .background(AppTheme.softPanel)
        .navigationTitle(animal.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
