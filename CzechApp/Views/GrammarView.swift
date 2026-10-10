import SwiftUI

struct GrammarView: View {
    var body: some View {
        NavigationStack {
            FlipDeckView(items: GrammarRule.all) { rule in
                VStack(spacing: 16) {
                    Text(rule.title)
                        .font(.caption.weight(.semibold))
                        .textCase(.uppercase)
                        .foregroundStyle(.secondary)
                    Text(rule.prompt)
                        .font(.title2.weight(.semibold))
                }
                .multilineTextAlignment(.center)
            } back: { rule in
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        Text(rule.title).font(.title2.bold())
                        Text(rule.attributedBody)
                            .font(.callout)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .navigationTitle("Grammar")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

private extension GrammarRule {
    var attributedBody: AttributedString {
        let options = AttributedString.MarkdownParsingOptions(
            interpretedSyntax: .inlineOnlyPreservingWhitespace
        )
        return (try? AttributedString(markdown: body, options: options)) ?? AttributedString(body)
    }
}

#Preview {
    GrammarView()
}
