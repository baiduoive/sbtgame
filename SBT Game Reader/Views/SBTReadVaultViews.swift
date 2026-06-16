import SwiftUI

struct SBTReadVaultView: View {
    @State private var category: SBTReadLane = .attack

    private var filtered: [SBTReadCard] {
        SBTPlaybookAtlas.readCards.filter { $0.category == category }
    }

    var body: some View {
        ScrollScreen {
            HStack {
                EmptyBackButton().opacity(0)
                Text("Read Map Vault")
                    .font(.headline.weight(.black))
                    .frame(maxWidth: .infinity)
                Color.clear.frame(width: 36, height: 36)
            }
            HStack(spacing: 18) {
                ForEach(SBTReadLane.allCases) { item in
                    Button { category = item } label: {
                        CapsuleTab(title: item.rawValue, isSelected: item == category)
                    }
                    .buttonStyle(.plain)
                }
            }
            VStack(spacing: 10) {
                ForEach(filtered) { pattern in
                    NavigationLink(value: Route.readCard(pattern)) {
                        HStack(spacing: 12) {
                            Image(systemName: icon(for: category))
                                .foregroundStyle(.white)
                                .frame(width: 40, height: 40)
                                .background(SBT.red.opacity(0.92))
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                            VStack(alignment: .leading, spacing: 3) {
                                Text(pattern.sport.rawValue.uppercased())
                                    .font(.caption2.weight(.black))
                                    .foregroundStyle(SBT.red)
                                Text(pattern.title)
                                    .font(.headline.weight(.black))
                                    .foregroundStyle(SBT.ink)
                                Text(pattern.subtitle)
                                    .font(.caption.weight(.semibold))
                                    .foregroundStyle(SBT.muted)
                                    .lineLimit(1)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundStyle(SBT.muted)
                        }
                        .padding(12)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(SBT.line))
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private func icon(for category: SBTReadLane) -> String {
        switch category {
        case .attack: "circle.grid.cross.fill"
        case .defense: "shield.fill"
        case .transition: "bolt.fill"
        case .mental: "brain.head.profile"
        }
    }
}

struct SBTReadCardDetailView: View {
    let pattern: SBTReadCard

    var body: some View {
        ScrollScreen {
            HStack {
                EmptyBackButton()
                Text(pattern.title)
                    .font(.headline.weight(.black))
                    .frame(maxWidth: .infinity)
                Color.clear.frame(width: 36, height: 36)
            }
            Label(pattern.sport.rawValue, systemImage: pattern.sport.icon)
                .font(.caption.weight(.black))
                .foregroundStyle(SBT.red)
            HStack(spacing: 18) {
                CapsuleTab(title: "Brief", isSelected: true)
                CapsuleTab(title: "Best Window", isSelected: false)
                CapsuleTab(title: "Counter Read", isSelected: false)
            }
            SectionTitle(title: "What signal is \(pattern.title)?")
            Text(pattern.description)
                .font(.body.weight(.semibold))
                .foregroundStyle(SBT.ink)
            FieldDiagramView()
            SectionTitle(title: "Signal Cues")
            ForEach(pattern.howToSpot, id: \.self) { item in
                Label(item, systemImage: "checkmark.circle.fill")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(SBT.ink)
            }
            SectionTitle(title: "Reader Note")
            VStack(alignment: .leading, spacing: 8) {
                Text(pattern.whenWorks)
                    .font(.headline.weight(.bold))
                Text(pattern.whenFails)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(SBT.muted)
            }
            .padding(14)
            .background(SBT.soft)
            .clipShape(RoundedRectangle(cornerRadius: 8))
        }
        .navigationBarBackButtonHidden()
    }
}
