import Foundation

enum Gender: String {
    case masculineAnimate = "masculine animate"
    case masculineInanimate = "masculine inanimate"
    case feminine
    case neuter
}

/// A model noun whose declension stands in for a whole class of nouns.
struct NounParadigm: Identifiable {
    let word: String
    let meaning: String
    let gender: Gender
    let pattern: String
    /// Seven case forms in the Czech order: nominative … instrumental.
    let singular: [String]
    let plural: [String]
    let note: String?

    var id: String { word }

    static let caseNames = [
        "1. Nominative", "2. Genitive", "3. Dative", "4. Accusative",
        "5. Vocative", "6. Locative", "7. Instrumental",
    ]
}
