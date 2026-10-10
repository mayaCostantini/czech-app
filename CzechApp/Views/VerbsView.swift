import SwiftUI

struct VerbsView: View {
    var body: some View {
        NavigationStack {
            FlipDeckView(items: VerbParadigm.all) { verb in
                VStack(spacing: 12) {
                    Text(verb.group)
                        .font(.caption.weight(.semibold))
                        .textCase(.uppercase)
                        .foregroundStyle(.secondary)
                    Text(verb.infinitive)
                        .font(.system(size: 44, weight: .bold, design: .rounded))
                    Text(verb.meaning)
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }
                .multilineTextAlignment(.center)
            } back: { verb in
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        HStack(alignment: .firstTextBaseline) {
                            Text(verb.infinitive).font(.title2.bold())
                            Text("· \(verb.group)")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        ConjugationTable(verb: verb)
                        Grid(alignment: .leading, horizontalSpacing: 12, verticalSpacing: 6) {
                            GridRow {
                                Text("Past").font(.caption).foregroundStyle(.secondary)
                                Text("\(verb.pastParticiple) (jsem / jsi / –)").font(.callout.weight(.medium))
                            }
                            GridRow {
                                Text("Imperative").font(.caption).foregroundStyle(.secondary)
                                Text(verb.imperative).font(.callout.weight(.medium))
                            }
                        }
                        if let note = verb.note {
                            Text(note)
                                .font(.footnote)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .navigationTitle("Verb conjugations")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

private struct ConjugationTable: View {
    let verb: VerbParadigm

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Present").font(.caption.weight(.semibold)).foregroundStyle(.secondary)
            Divider()
            Grid(alignment: .leading, horizontalSpacing: 12, verticalSpacing: 6) {
                ForEach(VerbParadigm.persons.indices, id: \.self) { i in
                    GridRow(alignment: .firstTextBaseline) {
                        Text(VerbParadigm.persons[i])
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Text(verb.present[i])
                            .font(.callout.weight(.medium))
                    }
                }
            }
        }
    }
}

#Preview {
    VerbsView()
}
