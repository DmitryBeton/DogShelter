//
//  SharedViews.swift
//  DogShelter
//
//  Created by Codex on 29.04.2026.
//

import SwiftUI
import UIKit

struct AnimalCard: View {
    let animal: ShelterAnimal

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            RemoteImage(urlString: animal.photoURL, imageData: animal.photoData)
                .frame(height: 160)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(animal.name)
                        .font(.headline)
                        .foregroundStyle(AppTheme.brown)
                    Spacer()
                    if animal.isUrgent {
                        Image(systemName: "heart.fill")
                            .foregroundStyle(AppTheme.darkBrown)
                    }
                }

                Text("\(animal.ageText) · \(animal.sex)")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.secondaryText)

                if !animal.size.isEmpty {
                    Text(animal.size)
                        .font(.caption)
                        .foregroundStyle(AppTheme.darkBrown)
                }
            }
            .padding([.horizontal, .bottom], 12)
        }
        .background(AppTheme.background)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(AppTheme.border, lineWidth: 1)
        }
        .shadow(color: .black.opacity(0.08), radius: 10, x: 0, y: 5)
    }
}

struct CatalogRow: View {
    let animal: ShelterAnimal

    var body: some View {
        HStack(spacing: 12) {
            RemoteImage(urlString: animal.photoURL, imageData: animal.photoData)
                .frame(width: 78, height: 78)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(animal.name)
                        .font(.headline)
                        .foregroundStyle(AppTheme.brown)
                    if animal.isUrgent {
                        Image(systemName: "exclamationmark.heart.fill")
                            .foregroundStyle(AppTheme.darkBrown)
                    }
                }
                Text("\(animal.species.rawValue) · \(animal.ageText) · \(animal.sex)")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.secondaryText)
                Text(animal.shortDescription)
                    .font(.caption)
                    .foregroundStyle(AppTheme.secondaryText)
                    .lineLimit(2)
            }
        }
        .padding(.vertical, 4)
    }
}

struct FactTile: View {
    let title: String
    let value: String
    let icon: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label(title, systemImage: icon)
                .font(.caption)
                .foregroundStyle(AppTheme.secondaryText)
            Text(value)
                .font(.headline)
                .foregroundStyle(AppTheme.primaryText)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(AppTheme.softPanel)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

struct FlowLayout: View {
    let items: [String]

    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 92), spacing: 8)], alignment: .leading, spacing: 8) {
            ForEach(items, id: \.self) { item in
                Text(item)
                    .font(.caption)
                    .foregroundStyle(AppTheme.brown)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 7)
                    .frame(maxWidth: .infinity)
                    .background(AppTheme.softAccent)
                    .clipShape(Capsule())
            }
        }
    }
}

struct RemoteImage: View {
    let urlString: String
    let imageData: Data?

    init(urlString: String, imageData: Data? = nil) {
        self.urlString = urlString
        self.imageData = imageData
    }

    var body: some View {
        Group {
            if let imageData, let image = UIImage(data: imageData) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                AsyncImage(url: URL(string: urlString)) { phase in
                    switch phase {
                    case .empty:
                        ZStack {
                            AppTheme.softPanel
                            ProgressView()
                                .tint(AppTheme.brown)
                        }
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                    case .failure:
                        ZStack {
                            AppTheme.softPanel
                            Image(systemName: "photo")
                                .font(.title)
                                .foregroundStyle(AppTheme.secondaryText)
                        }
                    @unknown default:
                        AppTheme.softPanel
                    }
                }
            }
        }
        .clipped()
    }
}

struct InfoLine: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title)
                .foregroundStyle(AppTheme.secondaryText)
            Spacer()
            Text(value)
                .font(.body.monospacedDigit())
                .foregroundStyle(AppTheme.primaryText)
        }
    }
}
