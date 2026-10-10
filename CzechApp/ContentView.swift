import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            NounsView()
                .tabItem { Label("Nouns", systemImage: "textformat.abc") }
            VerbsView()
                .tabItem { Label("Verbs", systemImage: "bolt.fill") }
            GrammarView()
                .tabItem { Label("Grammar", systemImage: "book.fill") }
            VocabularyView()
                .tabItem { Label("Vocabulary", systemImage: "rectangle.on.rectangle.angled") }
        }
    }
}

#Preview {
    ContentView()
        .environment(VocabStore(fileURL: URL.temporaryDirectory.appending(path: "preview-vocab.json")))
}
