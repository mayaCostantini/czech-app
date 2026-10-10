import Foundation

struct GrammarRule: Identifiable {
    let title: String
    let prompt: String
    /// Markdown (inline styles only; newlines are preserved).
    let body: String

    var id: String { title }
}
