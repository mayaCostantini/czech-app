import SwiftUI

struct NounsView: View {
    var body: some View {
        NavigationStack {
            FlipDeckView(items: NounParadigm.all) { noun in
                VStack(spacing: 12) {
                    Text(noun.gender.rawValue.capitalized)
                        .font(.caption.weight(.semibold))
                        .textCase(.uppercase)
                        .foregroundStyle(.secondary)
                    Text(noun.word)
                        .font(.system(size: 44, weight: .bold, design: .rounded))
                    Text(noun.meaning)
                        .font(.title3)
                        .foregroundStyle(.secondary)
                    Text(noun.pattern)
                        .font(.footnote)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Capsule().fill(Color.accentColor.opacity(0.15)))
                }
                .multilineTextAlignment(.center)
            } back: { noun in
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        HStack(alignment: .firstTextBaseline) {
                            Text(noun.word).font(.title2.bold())
                            Text("· \(noun.gender.rawValue)")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        DeclensionTable(noun: noun)
                        if let note = noun.note {
                            Text(note)
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .navigationTitle("Noun declensions")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

private struct DeclensionTable: View {
    let noun: NounParadigm

    var body: some View {
        Grid(alignment: .leading, horizontalSpacing: 12, verticalSpacing: 6) {
            GridRow {
                Text("")
                Text("Singular").font(.caption.weight(.semibold)).foregroundStyle(.secondary)
                Text("Plural").font(.caption.weight(.semibold)).foregroundStyle(.secondary)
            }
            Divider().gridCellColumns(3)
            ForEach(NounParadigm.caseNames.indices, id: \.self) { i in
                GridRow(alignment: .firstTextBaseline) {
                    Text(NounParadigm.caseNames[i])
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text(noun.singular[i])
                        .font(.callout.weight(.medium))
                    Text(noun.plural[i])
                        .font(.callout.weight(.medium))
                }
            }
        }
    }
}

#Preview {
    NounsView()
}
