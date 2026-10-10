import Foundation
import Observation

struct VocabWord: Identifiable, Codable, Hashable {
    var id = UUID()
    var czech: String
    var english: String
}

/// User-entered vocabulary, persisted as a JSON file in the app's Documents folder.
@Observable
final class VocabStore {
    private(set) var words: [VocabWord] = []
    private let fileURL: URL

    init(fileURL: URL = URL.documentsDirectory.appending(path: "vocabulary.json")) {
        self.fileURL = fileURL
        load()
    }

    func add(czech: String, english: String) {
        words.append(VocabWord(czech: czech.trimmed, english: english.trimmed))
        save()
    }

    func update(_ word: VocabWord) {
        guard let i = words.firstIndex(where: { $0.id == word.id }) else { return }
        words[i] = VocabWord(id: word.id, czech: word.czech.trimmed, english: word.english.trimmed)
        save()
    }

    func delete(at offsets: IndexSet) {
        words.remove(atOffsets: offsets)
        save()
    }

    func move(from source: IndexSet, to destination: Int) {
        words.move(fromOffsets: source, toOffset: destination)
        save()
    }

    private func load() {
        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            words = Self.starterWords
            save()
            return
        }
        do {
            let data = try Data(contentsOf: fileURL)
            words = try JSONDecoder().decode([VocabWord].self, from: data)
        } catch {
            print("VocabStore: failed to load \(fileURL.lastPathComponent): \(error)")
        }
    }

    private func save() {
        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
            try encoder.encode(words).write(to: fileURL, options: .atomic)
        } catch {
            print("VocabStore: failed to save: \(error)")
        }
    }

    /// A handful of words so the practice deck isn't empty on first launch.
    private static let starterWords: [VocabWord] = [
        VocabWord(czech: "ahoj", english: "hi / bye"),
        VocabWord(czech: "dobrý den", english: "good day (formal hello)"),
        VocabWord(czech: "děkuji", english: "thank you"),
        VocabWord(czech: "prosím", english: "please / you're welcome"),
        VocabWord(czech: "ano", english: "yes"),
        VocabWord(czech: "ne", english: "no"),
        VocabWord(czech: "voda", english: "water"),
        VocabWord(czech: "pivo", english: "beer"),
    ]
}

private extension String {
    var trimmed: String { trimmingCharacters(in: .whitespacesAndNewlines) }
}
