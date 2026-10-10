import Foundation

/// A model verb whose conjugation stands in for a class of verbs.
struct VerbParadigm: Identifiable {
    let infinitive: String
    let meaning: String
    /// e.g. "Class 1 (-e)" or "Irregular"
    let group: String
    /// Present tense: já, ty, on/ona/ono, my, vy, oni.
    let present: [String]
    /// Past participle, masculine singular (used with být: "nesl jsem").
    let pastParticiple: String
    /// Imperative, 2nd person singular.
    let imperative: String
    let note: String?

    var id: String { infinitive }

    static let persons = ["já", "ty", "on / ona / ono", "my", "vy", "oni / ony / ona"]
}
