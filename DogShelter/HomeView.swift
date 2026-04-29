//
//  HomeView.swift
//  DogShelter
//
//  Created by Codex on 29.04.2026.
//

import SwiftUI

struct HomeView: View {
    let animals: [ShelterAnimal]

    private var urgentAnimals: [ShelterAnimal] {
        animals.filter(\.isUrgent)
    }

    private var dogs: [ShelterAnimal] {
        animals.filter { $0.species == .dog && !$0.isUrgent }.prefix(4).map(\.self)
    }

    private var cats: [ShelterAnimal] {
        animals.filter { $0.species == .cat }.prefix(3).map(\.self)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                HeroHeader()

                AnimalCarousel(
                    title: "Срочно ищем дом",
                    subtitle: "Эти животные сейчас особенно нуждаются в семье.",
                    animals: urgentAnimals
                )

                AnimalCarousel(
                    title: "Прекрасные собаки",
                    subtitle: "Спокойные, активные, робкие и смелые, но все ждут своего человека.",
                    animals: dogs
                )

                AnimalCarousel(
                    title: "Не менее прекрасные котики",
                    subtitle: "Кошки из приюта, готовые стать частью дома.",
                    animals: cats
                )

                AdoptionStepsPreview()
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 28)
        }
        .background(AppTheme.softPanel)
        .navigationTitle("Друг из приюта")
    }
}

struct HeroHeader: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(alignment: .top, spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(AppTheme.softAccent)
                    Image(systemName: "pawprint.fill")
                        .font(.system(size: 34, weight: .semibold))
                        .foregroundStyle(AppTheme.brown)
                }
                .frame(width: 72, height: 72)

                VStack(alignment: .leading, spacing: 8) {
                    Text("АНО «Друг из приюта»")
                        .font(.title2.bold())
                        .foregroundStyle(AppTheme.primaryText)
                    Text("Каталог питомцев, правила пристройства, помощь приюту и админ-панель для актуализации карточек.")
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.secondaryText)
                }
            }

            HStack(spacing: 12) {
                NavigationLink {
                    CatalogView(animals: [])
                } label: {
                    Label("Найти друга", systemImage: "magnifyingglass")
                }
                .buttonStyle(PrimaryButtonStyle())

                NavigationLink {
                    HelpView()
                } label: {
                    Label("Помочь", systemImage: "heart.fill")
                }
                .buttonStyle(SecondaryButtonStyle())
            }
        }
        .panel()
        .padding(.top, 12)
    }
}

struct AnimalCarousel: View {
    let title: String
    let subtitle: String
    let animals: [ShelterAnimal]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(title.uppercased())
                    .font(.headline)
                    .foregroundStyle(AppTheme.primaryText)
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.secondaryText)
            }

            if animals.isEmpty {
                ContentUnavailableView("Питомцы появятся здесь", systemImage: "pawprint")
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 14) {
                        ForEach(animals) { animal in
                            NavigationLink {
                                AnimalDetailView(animal: animal)
                            } label: {
                                AnimalCard(animal: animal)
                                    .frame(width: 230)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
        }
    }
}

struct AdoptionStepsPreview: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Как проходит пристройство")
                .font(.headline)
                .foregroundStyle(AppTheme.primaryText)
            Text("Беседа с волонтерами, оценка условий, договор и поддержка после переезда питомца.")
                .foregroundStyle(AppTheme.secondaryText)
            NavigationLink {
                AdoptionRulesView()
            } label: {
                Label("Посмотреть этапы", systemImage: "list.bullet.rectangle")
            }
            .buttonStyle(SecondaryButtonStyle())
        }
        .panel()
    }
}
