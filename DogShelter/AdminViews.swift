//
//  AdminViews.swift
//  DogShelter
//
//  Created by Codex on 29.04.2026.
//

import PhotosUI
import SwiftData
import SwiftUI

struct AdminView: View {
    @AppStorage("adminLoggedIn") private var isLoggedIn = false

    var body: some View {
        Group {
            if isLoggedIn {
                AdminDashboardView {
                    isLoggedIn = false
                }
            } else {
                AdminLoginView {
                    isLoggedIn = true
                }
            }
        }
        .navigationTitle("Админ")
    }
}

struct AdminLoginView: View {
    let onSuccess: () -> Void
    @State private var login = ""
    @State private var password = ""
    @State private var errorMessage: String?

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "lock.shield")
                .font(.system(size: 54, weight: .semibold))
                .foregroundStyle(AppTheme.brown)

            Text("Вход для администратора")
                .font(.title2.bold())
                .foregroundStyle(AppTheme.primaryText)

            VStack(spacing: 12) {
                TextField("Логин", text: $login)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .textFieldStyle(.roundedBorder)

                SecureField("Пароль", text: $password)
                    .textFieldStyle(.roundedBorder)
            }

            if let errorMessage {
                Text(errorMessage)
                    .font(.footnote)
                    .foregroundStyle(.red)
            }

            Button {
                if login.trimmingCharacters(in: .whitespacesAndNewlines) == "admin",
                   password == "shelter2026" {
                    errorMessage = nil
                    onSuccess()
                } else {
                    errorMessage = "Неверный логин или пароль"
                }
            } label: {
                Label("Войти", systemImage: "arrow.right.circle")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(PrimaryButtonStyle())

            Text("Демо-доступ: admin / shelter2026")
                .font(.footnote)
                .foregroundStyle(AppTheme.secondaryText)
        }
        .padding(24)
        .frame(maxWidth: 420)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppTheme.softPanel)
    }
}

struct AdminDashboardView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \ShelterAnimal.name) private var animals: [ShelterAnimal]
    let onLogout: () -> Void

    @State private var selectedAnimal: ShelterAnimal?
    @State private var isShowingEditor = false

    var body: some View {
        List {
            Section {
                ForEach(animals) { animal in
                    Button {
                        selectedAnimal = animal
                        isShowingEditor = true
                    } label: {
                        HStack(spacing: 12) {
                            RemoteImage(urlString: animal.photoURL, imageData: animal.photoData)
                                .frame(width: 64, height: 64)
                                .clipShape(RoundedRectangle(cornerRadius: 8))

                            VStack(alignment: .leading, spacing: 4) {
                                Text(animal.name)
                                    .font(.headline)
                                    .foregroundStyle(AppTheme.brown)
                                Text("\(animal.species.rawValue.lowercased()), \(animal.ageText), \(animal.sex)")
                                    .font(.subheadline)
                                    .foregroundStyle(AppTheme.secondaryText)
                            }

                            Spacer()

                            Image(systemName: "square.and.pencil")
                                .foregroundStyle(AppTheme.brown)
                        }
                    }
                }
                .onDelete(perform: deleteAnimals)
            } header: {
                Text("Карточки животных")
            }
        }
        .scrollContentBackground(.hidden)
        .background(AppTheme.softPanel)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button("Выйти", action: onLogout)
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    selectedAnimal = nil
                    isShowingEditor = true
                } label: {
                    Label("Добавить", systemImage: "plus")
                }
            }
        }
        .sheet(isPresented: $isShowingEditor) {
            NavigationStack {
                AnimalEditorView(animal: selectedAnimal) { draft in
                    save(draft, to: selectedAnimal)
                }
            }
        }
    }

    private func save(_ draft: AnimalDraft, to animal: ShelterAnimal?) {
        if let animal {
            animal.apply(draft)
        } else {
            modelContext.insert(ShelterAnimal(draft: draft))
        }

        try? modelContext.save()
    }

    private func deleteAnimals(at offsets: IndexSet) {
        for index in offsets {
            modelContext.delete(animals[index])
        }

        try? modelContext.save()
    }
}

struct AnimalEditorView: View {
    let animal: ShelterAnimal?
    let onSave: (AnimalDraft) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var species: AnimalSpecies
    @State private var name: String
    @State private var ageText: String
    @State private var sex: String
    @State private var size: String
    @State private var shelterSince: String
    @State private var hasBirthDate: Bool
    @State private var birthDate: Date
    @State private var photoURL: String
    @State private var photoData: Data?
    @State private var selectedPhotoItem: PhotosPickerItem?
    @State private var medicalDocumentURL: String
    @State private var medicalDocumentData: Data?
    @State private var selectedMedicalItem: PhotosPickerItem?
    @State private var shortDescription: String
    @State private var story: String
    @State private var tagsText: String
    @State private var isUrgent: Bool
    @State private var isAvailable: Bool

    init(animal: ShelterAnimal?, onSave: @escaping (AnimalDraft) -> Void) {
        self.animal = animal
        self.onSave = onSave
        _species = State(initialValue: animal?.species ?? .dog)
        _name = State(initialValue: animal?.name ?? "")
        _ageText = State(initialValue: animal?.ageText ?? "")
        _sex = State(initialValue: animal?.sex ?? "девочка")
        _size = State(initialValue: animal?.size ?? "")
        _shelterSince = State(initialValue: animal?.shelterSince ?? "")
        _hasBirthDate = State(initialValue: animal?.birthDate != nil)
        _birthDate = State(initialValue: animal?.birthDate ?? .now)
        _photoURL = State(initialValue: animal?.photoURL ?? "")
        _photoData = State(initialValue: animal?.photoData)
        _medicalDocumentURL = State(initialValue: animal?.medicalDocumentURL ?? "")
        _medicalDocumentData = State(initialValue: animal?.medicalDocumentData)
        _shortDescription = State(initialValue: animal?.shortDescription ?? "")
        _story = State(initialValue: animal?.story ?? "")
        _tagsText = State(initialValue: animal?.tagsText ?? "")
        _isUrgent = State(initialValue: animal?.isUrgent ?? false)
        _isAvailable = State(initialValue: animal?.isAvailable ?? true)
    }

    var body: some View {
        Form {
            Section("Основное") {
                Picker("Вид", selection: $species) {
                    ForEach(AnimalSpecies.allCases) { species in
                        Text(species.rawValue).tag(species)
                    }
                }

                TextField("Кличка", text: $name)
                TextField("Возраст", text: $ageText)
                Picker("Пол", selection: $sex) {
                    Text("девочка").tag("девочка")
                    Text("мальчик").tag("мальчик")
                }
                TextField("Рост", text: $size)
                TextField("В приюте с", text: $shelterSince)
            }

            Section("Даты и статус") {
                Toggle("Дата рождения известна", isOn: $hasBirthDate)
                if hasBirthDate {
                    DatePicker("Дата рождения", selection: $birthDate, displayedComponents: .date)
                }
                Toggle("Срочно ищет дом", isOn: $isUrgent)
                Toggle("Доступен для пристройства", isOn: $isAvailable)
            }

            Section("Фото и справки") {
                PhotosPicker(selection: $selectedPhotoItem, matching: .images) {
                    Label("Выбрать фото питомца", systemImage: "photo")
                }

                TextField("URL фото", text: $photoURL, axis: .vertical)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()

                PhotosPicker(selection: $selectedMedicalItem, matching: .images) {
                    Label("Выбрать фото справки", systemImage: "doc.viewfinder")
                }

                TextField("URL фото справки или документа", text: $medicalDocumentURL, axis: .vertical)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()

                if photoData != nil || !photoURL.isEmpty {
                    RemoteImage(urlString: photoURL, imageData: photoData)
                        .frame(height: 180)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }

                if medicalDocumentData != nil || !medicalDocumentURL.isEmpty {
                    RemoteImage(urlString: medicalDocumentURL, imageData: medicalDocumentData)
                        .frame(height: 180)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }

            Section("Описание") {
                TextField("Короткое описание", text: $shortDescription, axis: .vertical)
                    .lineLimit(2...4)
                TextField("История", text: $story, axis: .vertical)
                    .lineLimit(5...10)
                TextField("Теги через запятую", text: $tagsText, axis: .vertical)
            }
        }
        .scrollContentBackground(.hidden)
        .background(AppTheme.softPanel)
        .navigationTitle(animal == nil ? "Новая карточка" : "Редактирование")
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Отмена") {
                    dismiss()
                }
            }
            ToolbarItem(placement: .confirmationAction) {
                Button("Сохранить") {
                    onSave(draft)
                    dismiss()
                }
                .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
        }
        .onChange(of: selectedPhotoItem) { _, newItem in
            Task {
                if let data = try? await newItem?.loadTransferable(type: Data.self) {
                    photoData = data
                }
            }
        }
        .onChange(of: selectedMedicalItem) { _, newItem in
            Task {
                if let data = try? await newItem?.loadTransferable(type: Data.self) {
                    medicalDocumentData = data
                }
            }
        }
    }

    private var draft: AnimalDraft {
        AnimalDraft(
            sourceID: animal?.sourceID ?? "local-\(UUID().uuidString)",
            species: species,
            name: name,
            ageText: ageText,
            sex: sex,
            size: size,
            shelterSince: shelterSince,
            birthDate: hasBirthDate ? birthDate : nil,
            photoURL: photoURL,
            photoData: photoData,
            medicalDocumentURL: medicalDocumentURL,
            medicalDocumentData: medicalDocumentData,
            shortDescription: shortDescription,
            story: story,
            tagsText: tagsText,
            isUrgent: isUrgent,
            isAvailable: isAvailable
        )
    }
}
