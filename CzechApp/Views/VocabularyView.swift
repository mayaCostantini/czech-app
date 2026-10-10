import SwiftUI

struct VocabularyView: View {
    private enum Mode: String, CaseIterable {
        case practice = "Practice"
        case words = "My words"
    }

    enum Language: String, CaseIterable {
        case czech = "Czech"
        case english = "English"
    }

    @Environment(VocabStore.self) private var store
    @State private var mode: Mode = .practice
    @AppStorage("vocabFrontLanguage") private var frontLanguage: Language = .czech

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Picker("Mode", selection: $mode) {
                    ForEach(Mode.allCases, id: \.self) { Text($0.rawValue) }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.vertical, 8)
                .background(Color(.systemGroupedBackground))

                switch mode {
                case .practice: practice
                case .words: WordListView()
                }
            }
            .navigationTitle("Vocabulary")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private var practice: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Show first")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Picker("Show first", selection: $frontLanguage) {
                    ForEach(Language.allCases, id: \.self) { Text($0.rawValue) }
                }
                .pickerStyle(.segmented)
            }
            .padding(.horizontal)
            .padding(.top, 8)
            .background(Color(.systemGroupedBackground))

            FlipDeckView(items: store.words) { word in
                wordFace(text: word.text(in: frontLanguage), language: frontLanguage)
            } back: { word in
                wordFace(text: word.text(in: frontLanguage.other), language: frontLanguage.other)
            }
            // Recreate the deck when the direction changes so the current card isn't left mid-flip.
            .id(frontLanguage)
        }
    }

    private func wordFace(text: String, language: Language) -> some View {
        VStack(spacing: 12) {
            Text(language.rawValue)
                .font(.caption.weight(.semibold))
                .textCase(.uppercase)
                .foregroundStyle(.secondary)
            Text(text)
                .font(.system(size: 36, weight: .bold, design: .rounded))
                .minimumScaleFactor(0.5)
        }
        .multilineTextAlignment(.center)
    }
}

private extension VocabularyView.Language {
    var other: Self { self == .czech ? .english : .czech }
}

private extension VocabWord {
    func text(in language: VocabularyView.Language) -> String {
        language == .czech ? czech : english
    }
}

// MARK: - Word list

private struct WordListView: View {
    @Environment(VocabStore.self) private var store
    @State private var editing: VocabWord?
    @State private var isAdding = false

    var body: some View {
        List {
            ForEach(store.words) { word in
                Button {
                    editing = word
                } label: {
                    HStack {
                        Text(word.czech)
                        Spacer()
                        Text(word.english).foregroundStyle(.secondary)
                    }
                }
                .foregroundStyle(.primary)
            }
            .onDelete { store.delete(at: $0) }
            .onMove { store.move(from: $0, to: $1) }
        }
        .overlay {
            if store.words.isEmpty {
                ContentUnavailableView(
                    "No words yet",
                    systemImage: "plus.rectangle.on.rectangle",
                    description: Text("Tap + to add your first word.")
                )
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarLeading) { EditButton() }
            ToolbarItem(placement: .topBarTrailing) {
                Button { isAdding = true } label: { Label("Add word", systemImage: "plus") }
            }
        }
        .sheet(isPresented: $isAdding) {
            WordEditor(title: "New word") { czech, english in
                store.add(czech: czech, english: english)
            }
        }
        .sheet(item: $editing) { word in
            WordEditor(title: "Edit word", czech: word.czech, english: word.english) { czech, english in
                store.update(VocabWord(id: word.id, czech: czech, english: english))
            }
        }
    }
}

private struct WordEditor: View {
    let title: String
    @State var czech = ""
    @State var english = ""
    let onSave: (String, String) -> Void

    @Environment(\.dismiss) private var dismiss
    @FocusState private var focus: Field?

    private enum Field { case czech, english }

    private var canSave: Bool {
        !czech.trimmingCharacters(in: .whitespaces).isEmpty
            && !english.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                TextField("Czech", text: $czech)
                    .focused($focus, equals: .czech)
                    .submitLabel(.next)
                    .onSubmit { focus = .english }
                TextField("English", text: $english)
                    .focused($focus, equals: .english)
                    .submitLabel(.done)
                    .onSubmit { if canSave { save() } }
            }
            .textInputAutocapitalization(.never)
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save", action: save).disabled(!canSave)
                }
            }
            .onAppear { focus = .czech }
        }
        .presentationDetents([.medium])
    }

    private func save() {
        onSave(czech, english)
        dismiss()
    }
}

#Preview {
    VocabularyView()
        .environment(VocabStore(fileURL: URL.temporaryDirectory.appending(path: "preview-vocab.json")))
}
