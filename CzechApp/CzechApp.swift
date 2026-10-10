import SwiftUI

@main
struct CzechApp: App {
    @State private var vocabStore = VocabStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(vocabStore)
        }
    }
}
