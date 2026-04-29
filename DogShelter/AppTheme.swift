//
//  AppTheme.swift
//  DogShelter
//
//  Created by Codex on 29.04.2026.
//

import SwiftUI
import UIKit

struct AppTheme {
    static let accent = Color(hex: 0xF2C37A)
    static let accentDark = Color(hex: 0xD9A963)
    static let brown = Color(hex: 0xB87A41)
    static let darkBrown = Color(hex: 0xBC7A2E)
    static let primaryText = Color(hex: 0x333333)
    static let secondaryText = Color(hex: 0x5F5248)
    static let textOnDark = Color(hex: 0xE8E2DC)
    static let border = Color(hex: 0xDDDDDD)
    static let background = Color.white
    static let softPanel = Color(hex: 0xFDF4EB)
    static let softAccent = Color(hex: 0xFEEFD8)

    static func applyNavigationAppearance() {
        let titleColor = UIColor(red: 0x33 / 255, green: 0x33 / 255, blue: 0x33 / 255, alpha: 1)
        let appearance = UINavigationBarAppearance()
        appearance.configureWithDefaultBackground()
        appearance.titleTextAttributes = [.foregroundColor: titleColor]
        appearance.largeTitleTextAttributes = [.foregroundColor: titleColor]

        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance
        UINavigationBar.appearance().tintColor = UIColor(red: 0xB8 / 255, green: 0x7A / 255, blue: 0x41 / 255, alpha: 1)
    }
}

extension Color {
    init(hex: UInt, opacity: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }
}

struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(AppTheme.darkBrown)
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(configuration.isPressed ? AppTheme.accentDark : AppTheme.accent)
            .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

struct SecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(AppTheme.brown)
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(configuration.isPressed ? AppTheme.softAccent : AppTheme.softPanel)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .overlay {
                RoundedRectangle(cornerRadius: 8)
                    .stroke(AppTheme.border, lineWidth: 1)
            }
    }
}

extension View {
    func panel() -> some View {
        padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(AppTheme.background)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            .overlay {
                RoundedRectangle(cornerRadius: 8)
                    .stroke(AppTheme.border, lineWidth: 1)
            }
            .shadow(color: .black.opacity(0.06), radius: 10, x: 0, y: 5)
    }
}
