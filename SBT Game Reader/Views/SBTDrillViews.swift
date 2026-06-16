import SwiftUI

struct SBTDailyDrillsView: View {
    @EnvironmentObject private var appState: SBTReaderState
    private var mainChallenge: SBTReadDrill { SBTPlaybookAtlas.drills[0] }

    var body: some View {
        ScrollScreen {
            HStack {
                EmptyBackButton().opacity(0)
                Text("Daily Read Drill")
                    .font(.headline.weight(.black))
                    .frame(maxWidth: .infinity)
                Color.clear.frame(width: 36, height: 36)
            }
            VStack(spacing: 16) {
                Text("Complete today's read drill\nto unlock XP and badges!")
                    .font(.headline.weight(.bold))
                    .multilineTextAlignment(.center)
                    .foregroundStyle(SBT.ink)
                NavigationLink(value: Route.drill(mainChallenge)) {
                    HStack(spacing: 14) {
                        Image(systemName: "scope")
                            .foregroundStyle(.white)
                            .frame(width: 52, height: 52)
                            .background(SBT.red)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                        VStack(alignment: .leading, spacing: 4) {
                            Text(mainChallenge.sport.rawValue.uppercased())
                                .font(.caption2.weight(.black))
                                .foregroundStyle(SBT.red)
                            Text(mainChallenge.title)
                                .font(.headline.weight(.black))
                            Text(mainChallenge.prompt)
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(SBT.muted)
                        }
                        Spacer()
                        Text("Start")
                            .font(.caption.weight(.black))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 18)
                            .frame(height: 36)
                            .background(SBT.red)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .foregroundStyle(SBT.ink)
                    .padding(16)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(SBT.line))
                }
                .buttonStyle(.plain)
            }
            .padding(18)
            .background(SBT.soft)
            .clipShape(RoundedRectangle(cornerRadius: 8))

            SectionTitle(title: "More Read Drills")
            ForEach(SBTPlaybookAtlas.drills.dropFirst().prefix(12)) { challenge in
                NavigationLink(value: Route.drill(challenge)) {
                    HStack {
                        Image(systemName: "target")
                            .foregroundStyle(SBT.red)
                            .frame(width: 34, height: 34)
                            .background(SBT.red.opacity(0.1))
                            .clipShape(Circle())
                        Text(challenge.title)
                            .font(.subheadline.weight(.black))
                            .foregroundStyle(SBT.ink)
                        Spacer()
                        Text(challenge.sport.rawValue)
                            .font(.caption2.weight(.black))
                            .foregroundStyle(SBT.blue)
                        Text("+\(challenge.xp) XP")
                            .font(.caption.weight(.black))
                            .foregroundStyle(SBT.ink)
                    }
                    .padding(12)
                    .background(SBT.soft)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                .buttonStyle(.plain)
            }
        }
    }
}

struct SBTReadDrillView: View {
    let challenge: SBTReadDrill
    @State private var selected: Int?
    @State private var checked = false

    var body: some View {
        ScrollScreen {
            HStack {
                EmptyBackButton()
                Text("SBT Read Coach")
                    .font(.headline.weight(.black))
                    .frame(maxWidth: .infinity)
                Color.clear.frame(width: 36, height: 36)
            }
            Text("1 / 10")
                .font(.caption.weight(.black))
                .foregroundStyle(SBT.muted)
            Label(challenge.sport.rawValue, systemImage: challenge.sport.icon)
                .font(.caption.weight(.black))
                .foregroundStyle(SBT.red)
            Text(challenge.prompt.uppercased())
                .font(.headline.weight(.black))
                .foregroundStyle(SBT.ink)
            FieldDiagramView()
            VStack(spacing: 10) {
                ForEach(challenge.options.indices, id: \.self) { index in
                    Button { selected = index } label: {
                        HStack(spacing: 12) {
                            Image(systemName: selected == index ? "largecircle.fill.circle" : "circle")
                            Text(challenge.options[index])
                                .font(.subheadline.weight(.bold))
                            Spacer()
                        }
                        .foregroundStyle(selected == index ? SBT.red : SBT.ink)
                        .padding(14)
                        .background(SBT.soft)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .buttonStyle(.plain)
                }
            }
            if checked {
                SBTReadResultView(isCorrect: selected == challenge.correctIndex, challenge: challenge)
            }
            PrimaryButton(title: checked ? "Next" : "Check", icon: checked ? "arrow.right" : "checkmark") {
                checked = true
            }
            .disabled(selected == nil)
            .opacity(selected == nil ? 0.55 : 1)
        }
        .navigationBarBackButtonHidden()
    }
}

struct SBTReadResultView: View {
    let isCorrect: Bool
    let challenge: SBTReadDrill

    var body: some View {
        VStack(spacing: 12) {
            Text(isCorrect ? "Correct!" : "Good read, try again")
                .font(.system(size: 28, weight: .black, design: .rounded))
                .foregroundStyle(isCorrect ? SBT.grass : SBT.red)
            Text(isCorrect ? "It's \(challenge.options[challenge.correctIndex])" : "The strongest answer is \(challenge.options[challenge.correctIndex]).")
                .font(.headline.weight(.bold))
                .foregroundStyle(SBT.ink)
            VStack(alignment: .leading, spacing: 6) {
                Text("Why?")
                    .font(.caption.weight(.black))
                ForEach(challenge.why, id: \.self) { why in
                    Text("• \(why)")
                        .font(.caption.weight(.semibold))
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(18)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .overlay(RoundedRectangle(cornerRadius: 8).stroke(SBT.line))
    }
}
