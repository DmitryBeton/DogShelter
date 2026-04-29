//
//  InfoViews.swift
//  DogShelter
//
//  Created by Codex on 29.04.2026.
//

import SwiftUI

struct HelpView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text("Помочь приюту")
                    .font(.largeTitle.bold())
                    .foregroundStyle(AppTheme.brown)

                Text("Приют существует благодаря людям, которые помогают кормом, лечением, оплатой передержек, руками и репостами.")
                    .foregroundStyle(AppTheme.secondaryText)

                VStack(alignment: .leading, spacing: 12) {
                    Text("Реквизиты для перевода")
                        .font(.title3.bold())
                        .foregroundStyle(AppTheme.primaryText)
                    InfoLine(title: "ИНН", value: "7447317339")
                    InfoLine(title: "Счет", value: "40703810872000021177")
                    InfoLine(title: "БИК банка", value: "047501602")
                }
                .panel()

                VStack(alignment: .leading, spacing: 12) {
                    Text("Чем еще помочь")
                        .font(.title3.bold())
                        .foregroundStyle(AppTheme.primaryText)
                    Label("Корм, лекарства, амуниция и наполнители", systemImage: "shippingbox")
                    Label("Выгул, уборка, социализация и перевозка животных", systemImage: "figure.walk")
                    Label("Информационная помощь и репосты карточек", systemImage: "megaphone")
                }
                .foregroundStyle(AppTheme.primaryText)
                .panel()

                Link(destination: URL(string: "https://vk.com/zoosnejinsk")!) {
                    Label("Открыть группу ВК", systemImage: "link")
                }
                .buttonStyle(SecondaryButtonStyle())
            }
            .padding(16)
        }
        .background(AppTheme.softPanel)
        .navigationTitle("Помочь")
    }
}

struct ShelterInfoView: View {
    var body: some View {
        List {
            Section {
                Text("Приют для собак был основан в 2012 году командой волонтеров при поддержке горожан и местных властей. С тех пор более 600 собак и кошек нашли новый дом.")
                Text("Приют находится около ЖБИ, в черте города. Посещения и знакомство с животными лучше согласовывать заранее с волонтерами.")
            } header: {
                SectionHeader("О приюте")
            }

            Section {
                NavigationLink("Этапы пристройства") {
                    AdoptionRulesView()
                }
                Link("Написать волонтерам", destination: URL(string: "https://vk.me/club38877901")!)
            } header: {
                SectionHeader("Как взять питомца")
            }

            Section {
                Link("Группа ВК", destination: URL(string: "https://vk.com/zoosnejinsk")!)
                Text("АНО «Друг из приюта»")
                Text("Снежинск, район ЖБИ")
            } header: {
                SectionHeader("Контакты")
            }
        }
        .foregroundStyle(AppTheme.textOnDark)
        .scrollContentBackground(.hidden)
        .background(AppTheme.softPanel)
        .navigationTitle("Информация")
    }
}

struct AdoptionRulesView: View {
    var body: some View {
        List {
            Label("Беседа с волонтерами о будущем доме и ожиданиях", systemImage: "1.circle")
            Label("Оценка совместимости с рекомендациями по уходу", systemImage: "2.circle")
            Label("Подписание договора передачи питомца", systemImage: "3.circle")
            Label("Переезд домой без цепи и небезопасных условий", systemImage: "4.circle")
            Label("Поддержка после пристройства и связь с волонтерами", systemImage: "5.circle")
        }
        .foregroundStyle(AppTheme.primaryText)
        .scrollContentBackground(.hidden)
        .background(AppTheme.softPanel)
        .navigationTitle("Взять питомца")
    }
}

struct SectionHeader: View {
    let title: String

    init(_ title: String) {
        self.title = title
    }

    var body: some View {
        Text(title)
            .font(.headline)
            .textCase(nil)
            .foregroundStyle(AppTheme.brown)
    }
}
