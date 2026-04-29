//
//  ShelterAnimal.swift
//  DogShelter
//
//  Created by Codex on 29.04.2026.
//

import Foundation
import SwiftData

enum AnimalSpecies: String, CaseIterable, Identifiable {
    case dog = "Собака"
    case cat = "Кошка"

    var id: String { rawValue }

    var pluralTitle: String {
        switch self {
        case .dog: "Собаки"
        case .cat: "Кошки"
        }
    }
}

@Model
final class ShelterAnimal {
    @Attribute(.unique) var sourceID: String
    var speciesRaw: String
    var name: String
    var ageText: String
    var sex: String
    var size: String
    var shelterSince: String
    var birthDate: Date?
    var photoURL: String
    @Attribute(.externalStorage) var photoData: Data?
    var medicalDocumentURL: String
    @Attribute(.externalStorage) var medicalDocumentData: Data?
    var shortDescription: String
    var story: String
    var tagsText: String
    var isUrgent: Bool
    var isAvailable: Bool
    var updatedAt: Date

    init(
        sourceID: String,
        species: AnimalSpecies,
        name: String,
        ageText: String,
        sex: String,
        size: String = "",
        shelterSince: String = "",
        birthDate: Date? = nil,
        photoURL: String,
        photoData: Data? = nil,
        medicalDocumentURL: String = "",
        medicalDocumentData: Data? = nil,
        shortDescription: String,
        story: String,
        tagsText: String,
        isUrgent: Bool = false,
        isAvailable: Bool = true,
        updatedAt: Date = .now
    ) {
        self.sourceID = sourceID
        self.speciesRaw = species.rawValue
        self.name = name
        self.ageText = ageText
        self.sex = sex
        self.size = size
        self.shelterSince = shelterSince
        self.birthDate = birthDate
        self.photoURL = photoURL
        self.photoData = photoData
        self.medicalDocumentURL = medicalDocumentURL
        self.medicalDocumentData = medicalDocumentData
        self.shortDescription = shortDescription
        self.story = story
        self.tagsText = tagsText
        self.isUrgent = isUrgent
        self.isAvailable = isAvailable
        self.updatedAt = updatedAt
    }

    var species: AnimalSpecies {
        get { AnimalSpecies(rawValue: speciesRaw) ?? .dog }
        set { speciesRaw = newValue.rawValue }
    }

    var tags: [String] {
        tagsText
            .split(separator: ",")
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
    }
}

struct ShelterSeedData {
    static let baseURL = "https://drugizpriyuta.ru"

    static var animals: [ShelterAnimal] {
        [
            ShelterAnimal(
                sourceID: "dog-122",
                species: .dog,
                name: "Вилена",
                ageText: "5 лет",
                sex: "девочка",
                size: "по колено",
                shelterSince: "2020 года",
                birthDate: date(2020, 4, 15),
                photoURL: "\(baseURL)/media/dogs/122/2026-03-25_201857.png",
                medicalDocumentURL: "",
                shortDescription: "Спокойная, застенчивая и очень нежная собака, которая знает правила жизни в квартире.",
                story: "Вилена выжила щенком после тяжелой истории, была вылечена и вернулась в приют после пяти лет жизни дома по семейным обстоятельствам. Сейчас она живет на передержке у волонтера и ищет спокойных последовательных людей.",
                tagsText: "хороший зверь, серый, квартирная",
                isUrgent: true
            ),
            ShelterAnimal(
                sourceID: "dog-121",
                species: .dog,
                name: "Мато",
                ageText: "1 год",
                sex: "мальчик",
                size: "по колено",
                shelterSince: "2025 года",
                birthDate: date(2025, 1, 20),
                photoURL: "\(baseURL)/media/dogs/121/2026-03-25_165915.png",
                shortDescription: "Молодой добрый пес, которому особенно нужен свой человек.",
                story: "Мато активный, контактный и быстро учится. Ему подойдет семья, готовая уделять время прогулкам, знакомству с городом и мягкой адаптации.",
                tagsText: "молодой, активный, добрый",
                isUrgent: true
            ),
            ShelterAnimal(
                sourceID: "dog-115",
                species: .dog,
                name: "Бакс",
                ageText: "2 года",
                sex: "мальчик",
                size: "выше колена",
                shelterSince: "2024 года",
                birthDate: date(2024, 2, 5),
                photoURL: "\(baseURL)/media/dogs/115/2026-03-25_171823.png",
                shortDescription: "Крупный уверенный пес для людей, которые любят долгие прогулки.",
                story: "Бакс внимательно слушает человека, хорошо реагирует на спокойный тон и постепенно раскрывается рядом с надежным проводником.",
                tagsText: "крупный, уверенный, прогулки",
                isUrgent: true
            ),
            ShelterAnimal(
                sourceID: "dog-111",
                species: .dog,
                name: "Джерри",
                ageText: "3 года",
                sex: "девочка",
                size: "по колено",
                shelterSince: "2023 года",
                birthDate: date(2023, 3, 10),
                photoURL: "\(baseURL)/media/dogs/111/2026-03-26_112221.png",
                shortDescription: "Ласковая собака среднего размера с мягким характером.",
                story: "Джерри тянется к людям, любит внимание и спокойно относится к прогулкам. Ей нужен дом, где не торопят и дают привыкнуть.",
                tagsText: "ласковая, спокойная, средняя"
            ),
            ShelterAnimal(
                sourceID: "dog-67",
                species: .dog,
                name: "Мышка",
                ageText: "2 года",
                sex: "девочка",
                size: "ниже колена",
                shelterSince: "2024 года",
                birthDate: date(2024, 5, 18),
                photoURL: "\(baseURL)/media/dogs/67/2026-03-26_102305.png",
                shortDescription: "Небольшая аккуратная девочка, которой важно доверие.",
                story: "Мышка осторожничает при первом знакомстве, но быстро оживает рядом с терпеливым человеком. Подойдет для тихого дома.",
                tagsText: "маленькая, нежная, осторожная"
            ),
            ShelterAnimal(
                sourceID: "dog-99",
                species: .dog,
                name: "Чайка",
                ageText: "8 лет",
                sex: "девочка",
                size: "по колено",
                shelterSince: "2018 года",
                birthDate: date(2018, 6, 1),
                photoURL: "\(baseURL)/media/dogs/99/2026-03-26_081845.png",
                shortDescription: "Взрослая спокойная собака, которая ценит понятный режим.",
                story: "Чайке нужен размеренный дом без суеты. Она умеет гулять рядом, любит спокойное внимание и заслуживает теплую старость рядом с человеком.",
                tagsText: "взрослая, спокойная, добрая"
            ),
            ShelterAnimal(
                sourceID: "cat-3",
                species: .cat,
                name: "Брошка",
                ageText: "1 год",
                sex: "девочка",
                shelterSince: "2025 года",
                birthDate: date(2025, 3, 8),
                photoURL: "\(baseURL)/media/cats/3/2026-03-25_064614.png",
                shortDescription: "Юная кошка с живым характером и большим любопытством.",
                story: "Брошка наблюдательная, игривая и быстро привыкает к ласковому обращению. Ей подойдет дом, где готовы играть и уважать личное пространство.",
                tagsText: "пушистая, молодая, любопытная"
            ),
            ShelterAnimal(
                sourceID: "cat-1",
                species: .cat,
                name: "Марфа",
                ageText: "3 года",
                sex: "девочка",
                shelterSince: "2023 года",
                birthDate: date(2023, 4, 11),
                photoURL: "\(baseURL)/media/cats/1/2026-03-20_152747.png",
                shortDescription: "Спокойная кошка для уютного дома и мягкого общения.",
                story: "Марфа любит наблюдать за происходящим и сама выбирает момент для ласки. Рядом с внимательными людьми становится очень домашней.",
                tagsText: "спокойная, домашняя, нежная"
            )
        ]
    }

    private static func date(_ year: Int, _ month: Int, _ day: Int) -> Date {
        Calendar.current.date(from: DateComponents(year: year, month: month, day: day)) ?? .now
    }
}
