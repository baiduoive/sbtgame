import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject private var appState: SBTReaderState
    @State private var page = 0

    var body: some View {
        VStack(spacing: 0) {
            TabView(selection: $page) {
                intro.tag(0)
                chooseSports.tag(1)
                start.tag(2)
            }
            .tabViewStyle(.page(indexDisplayMode: .always))

            PrimaryButton(title: page == 2 ? "Start Reading" : "Continue", icon: page == 2 ? "play.fill" : "arrow.right") {
                if page < 2 {
                    withAnimation { page += 1 }
                } else {
                    appState.hasCompletedOnboarding = true
                }
            }
            .padding(20)
        }
        .background(Color.white)
    }

    private var intro: some View {
        VStack(alignment: .leading, spacing: 28) {
            SBTLogo()
            VStack(alignment: .leading, spacing: 10) {
                Text("Read the match, understand the game")
                    .font(.system(size: 38, weight: .black, design: .rounded))
                    .foregroundStyle(SBT.ink)
                    .fixedSize(horizontal: false, vertical: true)
                Text("Learn how to recognize SBT match signals, understand match scenarios and improve your sport IQ.")
                    .font(.headline)
                    .foregroundStyle(SBT.muted)
                    .fixedSize(horizontal: false, vertical: true)
            }
            HeroTacticsCard()
            Spacer()
        }
        .padding(26)
    }

    private var chooseSports: some View {
        VStack(alignment: .leading, spacing: 22) {
            Text("Choose sports you want to read")
                .font(.system(size: 34, weight: .black, design: .rounded))
                .foregroundStyle(SBT.ink)
            Text("Pick any sport. Each one includes match briefs, read cards, drills and lessons for offline learning.")
                .font(.headline)
                .foregroundStyle(SBT.muted)
            VStack(spacing: 10) {
                ForEach(SportKind.allCases) { sport in
                    Button { appState.toggleSport(sport) } label: {
                        HStack(spacing: 12) {
                            Image(systemName: appState.selectedSports.contains(sport) ? "checkmark.square.fill" : "square")
                                .foregroundStyle(appState.selectedSports.contains(sport) ? SBT.red : SBT.muted)
                            Image(systemName: sport.icon)
                                .frame(width: 24)
                            Text(sport.rawValue)
                                .font(.headline.weight(.bold))
                            Spacer()
                            Text("Ready")
                                .font(.caption.weight(.black))
                                .foregroundStyle(SBT.blue)
                        }
                        .foregroundStyle(SBT.ink)
                        .padding(14)
                        .background(SBT.soft)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .buttonStyle(.plain)
                }
            }
            Spacer()
        }
        .padding(26)
    }

    private var start: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Build your Read IQ")
                .font(.system(size: 38, weight: .black, design: .rounded))
                .foregroundStyle(SBT.ink)
            VStack(spacing: 12) {
                benefit("scope", "Decode signals")
                benefit("questionmark.bubble.fill", "Solve tactical situations")
                benefit("chart.line.uptrend.xyaxis", "Track your progress locally")
            }
            FieldDiagramView()
            Spacer()
        }
        .padding(26)
    }

    private func benefit(_ icon: String, _ title: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .foregroundStyle(.white)
                .frame(width: 42, height: 42)
                .background(SBT.red)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            Text(title)
                .font(.title3.weight(.black))
                .foregroundStyle(SBT.ink)
            Spacer()
        }
        .padding(12)
        .background(SBT.soft)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

struct HeroTacticsCard: View {
    var body: some View {
        ZStack(alignment: .leading) {
            RoundedRectangle(cornerRadius: 8)
                .fill(LinearGradient(colors: [SBT.red, SBT.deepRed], startPoint: .topLeading, endPoint: .bottomTrailing))
            FieldDiagramView(compact: true)
                .frame(width: 154)
                .opacity(0.28)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.trailing, 12)
            VStack(alignment: .leading, spacing: 12) {
                Text("Red-Zone Squeeze\nvs\nBreakout Surge")
                    .font(.system(size: 28, weight: .black, design: .rounded))
                    .foregroundStyle(.white)
                    .frame(width: 172, alignment: .leading)
                    .minimumScaleFactor(0.76)
                Text("Two opposite styles. One battle.")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.white.opacity(0.86))
                    .frame(width: 190, alignment: .leading)
            }
            .padding(22)
        }
        .frame(height: 210)
    }
}
