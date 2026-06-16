import SwiftUI

struct MatchLabSetupView: View {
    @EnvironmentObject private var appState: SBTReaderState
    @State private var teamA = "Red-Zone Squeeze"
    @State private var teamB = "Breakout Surge"
    @State private var selectedModifiers: Set<String> = []

    var body: some View {
        ScrollScreen {
            HStack {
                Text("Match Lab")
                    .font(.headline.weight(.black))
                    .frame(maxWidth: .infinity)
                Button("Reset") {
                    teamA = "Red-Zone Squeeze"
                    teamB = "Breakout Surge"
                    selectedModifiers.removeAll()
                }
                .font(.subheadline.weight(.bold))
                .foregroundStyle(SBT.ink)
            }
            styleSection("Select Team A Style", items: SBTPlaybookAtlas.teamAStyles, selection: $teamA, tint: SBT.red)
            styleSection("Select Team B Style", items: SBTPlaybookAtlas.teamBStyles, selection: $teamB, tint: SBT.blue)
            SectionTitle(title: "Additional Modifiers")
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                ForEach(SBTPlaybookAtlas.modifiers, id: \.self) { modifier in
                    Button {
                        if selectedModifiers.contains(modifier) { selectedModifiers.remove(modifier) } else { selectedModifiers.insert(modifier) }
                    } label: {
                        HStack {
                            Image(systemName: selectedModifiers.contains(modifier) ? "checkmark.circle.fill" : "circle")
                            Text(modifier)
                                .lineLimit(1)
                                .minimumScaleFactor(0.7)
                        }
                        .font(.caption.weight(.black))
                        .foregroundStyle(selectedModifiers.contains(modifier) ? SBT.red : SBT.ink)
                        .frame(maxWidth: .infinity)
                        .frame(height: 44)
                        .background(SBT.soft)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .buttonStyle(.plain)
                }
            }
            PrimaryButton(title: "Generate Match", icon: "sparkles") {
                appState.path.append(Route.labResult(SBTPlaybookAtlas.scenario(teamA: teamA, teamB: teamB)))
            }
        }
    }

    private func styleSection(_ title: String, items: [String], selection: Binding<String>, tint: Color) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            SectionTitle(title: title)
            ForEach(items, id: \.self) { item in
                Button { selection.wrappedValue = item } label: {
                    Text(item)
                        .font(.headline.weight(.bold))
                        .foregroundStyle(selection.wrappedValue == item ? .white : SBT.ink)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 14)
                        .frame(height: 44)
                        .background(selection.wrappedValue == item ? tint : SBT.soft)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                .buttonStyle(.plain)
            }
        }
    }
}

struct MatchLabResultView: View {
    let scenario: SBTLabScenario

    var body: some View {
        ScrollScreen {
            HStack {
                EmptyBackButton()
                Text("Match Lab Result")
                    .font(.headline.weight(.black))
                    .frame(maxWidth: .infinity)
                Color.clear.frame(width: 36, height: 36)
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(scenario.teamAStyle)
                    .font(.title2.weight(.black))
                    .foregroundStyle(SBT.red)
                Text("vs")
                    .font(.headline.weight(.black))
                    .foregroundStyle(SBT.ink)
                Text(scenario.teamBStyle)
                    .font(.title2.weight(.black))
                    .foregroundStyle(SBT.blue)
            }
            SectionTitle(title: "Expected Match Shape")
            VStack(spacing: 10) {
                HStack {
                    Text("\(scenario.teamAShare)%")
                        .font(.system(size: 26, weight: .black, design: .rounded))
                        .foregroundStyle(SBT.red)
                    Spacer()
                    Text("\(100 - scenario.teamAShare)%")
                        .font(.system(size: 26, weight: .black, design: .rounded))
                        .foregroundStyle(SBT.blue)
                }
                GeometryReader { proxy in
                    HStack(spacing: 0) {
                        Rectangle().fill(SBT.red).frame(width: proxy.size.width * CGFloat(scenario.teamAShare) / 100)
                        Rectangle().fill(SBT.blue)
                    }
                }
                .frame(height: 12)
                .clipShape(Capsule())
            }
            SectionTitle(title: "Key Battles")
            ForEach(scenario.keyBattles) { MeterCard(meter: $0) }
            list("Risks", scenario.risks, tint: SBT.red)
            list("Opportunities", scenario.opportunities, tint: SBT.grass)
            HStack(spacing: 12) {
                Button("Save") {}
                    .font(.headline.weight(.black))
                    .foregroundStyle(SBT.ink)
                    .frame(maxWidth: .infinity, minHeight: 48)
                    .background(SBT.soft)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                ShareLink(item: "\(scenario.teamAStyle) vs \(scenario.teamBStyle): \(scenario.teamAShare)% / \(100 - scenario.teamAShare)%") {
                    Text("Share")
                        .font(.headline.weight(.black))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, minHeight: 48)
                        .background(SBT.red)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
        }
        .navigationBarBackButtonHidden()
    }

    private func list(_ title: String, _ items: [String], tint: Color) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            SectionTitle(title: title)
            ForEach(items, id: \.self) { item in
                HStack {
                    Text(item)
                        .font(.subheadline.weight(.bold))
                    Spacer()
                    HStack(spacing: 3) {
                        ForEach(0..<4, id: \.self) { index in
                            Circle().fill(index < 3 ? tint : SBT.line).frame(width: 6, height: 6)
                        }
                    }
                }
            }
        }
    }
}
