import SwiftUI

/// A deck of flashcards. Tapping a card flips it; the arrow buttons move between cards.
struct FlipDeckView<Item: Identifiable, Front: View, Back: View>: View {
    let items: [Item]
    @ViewBuilder var front: (Item) -> Front
    @ViewBuilder var back: (Item) -> Back

    @State private var deck: [Item] = []
    @State private var index = 0
    @State private var isFlipped = false

    var body: some View {
        VStack(spacing: 16) {
            if deck.isEmpty {
                ContentUnavailableView("No cards yet", systemImage: "rectangle.on.rectangle.slash")
            } else {
                let item = deck[min(index, deck.count - 1)]

                FlipCard(isFlipped: isFlipped) {
                    front(item)
                } back: {
                    back(item)
                }
                .contentShape(Rectangle())
                .onTapGesture { isFlipped.toggle() }

                Text(isFlipped ? "Tap to flip back" : "Tap to reveal")
                    .font(.footnote)
                    .foregroundStyle(.secondary)

                HStack {
                    Button(action: previous) {
                        Label("Previous", systemImage: "chevron.left")
                    }
                    .disabled(index == 0)

                    Spacer()

                    Text("\(index + 1) / \(deck.count)")
                        .font(.subheadline.monospacedDigit())
                        .foregroundStyle(.secondary)

                    Spacer()

                    Button(action: shuffle) {
                        Label("Shuffle", systemImage: "shuffle")
                    }
                    Button(action: next) {
                        Label("Next", systemImage: "chevron.right")
                    }
                    .disabled(index >= deck.count - 1)
                }
                .labelStyle(.iconOnly)
                .buttonStyle(.bordered)
            }
        }
        .padding()
        .background(Color(.systemGroupedBackground))
        .onAppear { if deck.isEmpty { deck = items } }
        .onChange(of: items.map(\.id)) { _, _ in reset() }
    }

    private func next() {
        guard index < deck.count - 1 else { return }
        isFlipped = false
        index += 1
    }

    private func previous() {
        guard index > 0 else { return }
        isFlipped = false
        index -= 1
    }

    private func shuffle() {
        deck.shuffle()
        index = 0
        isFlipped = false
    }

    private func reset() {
        deck = items
        index = 0
        isFlipped = false
    }
}
