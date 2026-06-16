import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var appState: SBTReaderState
    private var story: SBTMatchBrief { SBTPlaybookAtlas.todaysStory(for: appState.selectedSports) }

    var body: some View {
        ScrollScreen {
            ScreenHeader(
                title: "SBT",
                subtitle: "Game Reader",
                trailing: AnyView(HStack(spacing: 6) {
                    Image(systemName: "flame.fill").foregroundStyle(SBT.red)
                    Text("\(appState.currentStreak)")
                        .font(.headline.weight(.black))
                        .foregroundStyle(SBT.ink)
                })
            )
            SectionTitle(title: "Today's Match Signal")
            NavigationLink(value: Route.story(story)) {
                HeroStoryCard(story: story)
            }
            .buttonStyle(.plain)

            SectionTitle(title: "Signal Meter", subtitle: "Compare each side's live cues")
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                ForEach(story.meters) { meter in
                    MeterCard(meter: meter)
                }
            }

            SectionTitle(title: "What To Watch", subtitle: "5 key moments in this match")
            VStack(spacing: 8) {
                ForEach(story.watchPoints, id: \.self) { point in
                    HStack(spacing: 10) {
                        Image(systemName: "eye.fill")
                            .foregroundStyle(SBT.red)
                        Text(point)
                            .font(.subheadline.weight(.bold))
                            .foregroundStyle(SBT.ink)
                        Spacer()
                    }
                    .padding(12)
                    .background(SBT.soft)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }

            SectionTitle(title: "Quick Actions")
            HStack(spacing: 10) {
                action("Start Match Lab", "flask") { appState.selectedTab = .lab }
                action("Read Map Vault", "book.closed") { appState.selectedTab = .library }
                action("Daily Read Drill", "scope") { appState.selectedTab = .drills }
            }
        }
    }

    private func action(_ title: String, _ icon: String, _ block: @escaping () -> Void) -> some View {
        Button(action: block) {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.title3.weight(.bold))
                Text(title)
                    .font(.caption.weight(.black))
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
            }
            .foregroundStyle(SBT.ink)
            .frame(maxWidth: .infinity)
            .frame(height: 86)
            .background(SBT.soft)
            .clipShape(RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(.plain)
    }
}

struct HeroStoryCard: View {
    let story: SBTMatchBrief

    var body: some View {
        ZStack(alignment: .leading) {
            RoundedRectangle(cornerRadius: 8)
                .fill(LinearGradient(colors: [SBT.red, SBT.deepRed], startPoint: .topLeading, endPoint: .bottomTrailing))
            FieldDiagramView(compact: true)
                .frame(width: 150)
                .opacity(0.28)
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding(.trailing, 10)
            VStack(alignment: .leading, spacing: 12) {
                Text(story.sport.rawValue.uppercased())
                    .font(.caption2.weight(.black))
                    .foregroundStyle(.white.opacity(0.86))
                Text(story.title.replacingOccurrences(of: " vs ", with: "\nvs\n"))
                    .font(.system(size: 25, weight: .black, design: .rounded))
                    .foregroundStyle(.white)
                    .frame(width: 165, alignment: .leading)
                    .minimumScaleFactor(0.72)
                Text(story.subtitle)
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.white.opacity(0.9))
                    .frame(width: 190, alignment: .leading)
                Text("View Story")
                    .font(.caption.weight(.black))
                    .foregroundStyle(SBT.red)
                    .padding(.horizontal, 16)
                    .frame(height: 34)
                    .background(Color.white)
                    .clipShape(Capsule())
            }
            .padding(18)
        }
        .frame(height: 170)
    }
}

struct MatchStoryDetailView: View {
    let story: SBTMatchBrief
    @State private var tab = "Brief"
    private let tabs = ["Brief", "Key Battle", "Watch For", "Risks"]

    var body: some View {
        ScrollScreen {
            HStack {
                EmptyBackButton()
                Text("Match Story")
                    .font(.headline.weight(.black))
                    .frame(maxWidth: .infinity)
                Color.clear.frame(width: 36, height: 36)
            }
            VStack(alignment: .leading, spacing: 4) {
                Label(story.sport.rawValue, systemImage: story.sport.icon)
                    .font(.caption.weight(.black))
                    .foregroundStyle(SBT.red)
                Text(story.title)
                    .font(.system(size: 28, weight: .black, design: .rounded))
                    .foregroundStyle(SBT.ink)
                Text(story.subtitle)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(SBT.muted)
            }
            HStack(spacing: 18) {
                ForEach(tabs, id: \.self) { item in
                    Button { tab = item } label: {
                        CapsuleTab(title: item, isSelected: tab == item)
                    }
                    .buttonStyle(.plain)
                }
            }
            content
        }
        .navigationBarBackButtonHidden()
    }

    @ViewBuilder
    private var content: some View {
        switch tab {
        case "Key Battle":
            VStack(alignment: .leading, spacing: 12) {
                SectionTitle(title: "Key Battle")
                Text(story.keyBattle)
                    .font(.title3.weight(.black))
                FieldDiagramView()
            }
        case "Watch For":
            bulletList(story.watchPoints, icon: "eye.fill")
        case "Risks":
            bulletList(story.risks, icon: "exclamationmark.triangle.fill")
        default:
            VStack(alignment: .leading, spacing: 16) {
                SectionTitle(title: "Brief")
                Text(story.overview)
                    .font(.body.weight(.semibold))
                    .foregroundStyle(SBT.ink)
                HStack(alignment: .top, spacing: 10) {
                    strengthCard("Primary strengths", story.highPressStrengths, SBT.red)
                    strengthCard("Response strengths", story.counterStrengths, SBT.blue)
                }
                SectionTitle(title: "Mini Field Diagram")
                FieldDiagramView()
            }
        }
    }

    private func strengthCard(_ title: String, _ points: [String], _ tint: Color) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline.weight(.black))
                .foregroundStyle(tint)
            ForEach(points, id: \.self) { point in
                Text("• \(point)")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(SBT.ink)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(SBT.soft)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }

    private func bulletList(_ items: [String], icon: String) -> some View {
        VStack(spacing: 10) {
            ForEach(items, id: \.self) { item in
                HStack(spacing: 10) {
                    Image(systemName: icon)
                        .foregroundStyle(SBT.red)
                    Text(item)
                        .font(.headline.weight(.bold))
                    Spacer()
                }
                .padding(14)
                .background(SBT.soft)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }
        }
    }
}
