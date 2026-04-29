//
//  AnimalDraft.swift
//  DogShelter
//
//  Created by Codex on 29.04.2026.
//

import Foundation

struct AnimalDraft {
    let sourceID: String
    let species: AnimalSpecies
    let name: String
    let ageText: String
    let sex: String
    let size: String
    let shelterSince: String
    let birthDate: Date?
    let photoURL: String
    let photoData: Data?
    let medicalDocumentURL: String
    let medicalDocumentData: Data?
    let shortDescription: String
    let story: String
    let tagsText: String
    let isUrgent: Bool
    let isAvailable: Bool
}

extension ShelterAnimal {
    convenience init(draft: AnimalDraft) {
        self.init(
            sourceID: draft.sourceID,
            species: draft.species,
            name: draft.name,
            ageText: draft.ageText,
            sex: draft.sex,
            size: draft.size,
            shelterSince: draft.shelterSince,
            birthDate: draft.birthDate,
            photoURL: draft.photoURL,
            photoData: draft.photoData,
            medicalDocumentURL: draft.medicalDocumentURL,
            medicalDocumentData: draft.medicalDocumentData,
            shortDescription: draft.shortDescription,
            story: draft.story,
            tagsText: draft.tagsText,
            isUrgent: draft.isUrgent,
            isAvailable: draft.isAvailable,
            updatedAt: .now
        )
    }

    func apply(_ draft: AnimalDraft) {
        species = draft.species
        name = draft.name
        ageText = draft.ageText
        sex = draft.sex
        size = draft.size
        shelterSince = draft.shelterSince
        birthDate = draft.birthDate
        photoURL = draft.photoURL
        photoData = draft.photoData
        medicalDocumentURL = draft.medicalDocumentURL
        medicalDocumentData = draft.medicalDocumentData
        shortDescription = draft.shortDescription
        story = draft.story
        tagsText = draft.tagsText
        isUrgent = draft.isUrgent
        isAvailable = draft.isAvailable
        updatedAt = .now
    }
}
