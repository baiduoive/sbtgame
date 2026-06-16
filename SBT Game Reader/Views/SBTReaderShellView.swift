import SwiftUI

enum Route: Hashable {
    case story(SBTMatchBrief)
    case labResult(SBTLabScenario)
    case readCard(SBTReadCard)
    case drill(SBTReadDrill)
    case lesson(SBTMicroLesson)
    case sports
    case achievements
    case settings
}

struct SBTReaderShellView: View {
    @EnvironmentObject private var appState: SBTReaderState
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    var body: some View {
        if appState.hasCompletedOnboarding {
            mainApp
        } else {
            OnboardingView()
        }
    }

    private var mainApp: some View {
        NavigationStack(path: $appState.path) {
            Group {
                if horizontalSizeClass == .regular {
                    iPadLayout
                } else {
                    iPhoneLayout
                }
            }
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .story(let story): MatchStoryDetailView(story: story)
                case .labResult(let scenario): MatchLabResultView(scenario: scenario)
                case .readCard(let pattern): SBTReadCardDetailView(pattern: pattern)
                case .drill(let challenge): SBTReadDrillView(challenge: challenge)
                case .lesson(let lesson): SBTMicroLessonDetailView(lesson: lesson)
                case .sports: SportsSelectorView()
                case .achievements: AchievementsView()
                case .settings: SettingsView()
                }
            }
        }
        .tint(SBT.red)
    }

    private var iPhoneLayout: some View {
        TabView(selection: $appState.selectedTab) {
            HomeView()
                .tabItem { Label("Home", systemImage: AppTab.home.icon) }
                .tag(AppTab.home)
            MatchLabSetupView()
                .tabItem { Label("Match Lab", systemImage: AppTab.lab.icon) }
                .tag(AppTab.lab)
            SBTReadVaultView()
                .tabItem { Label("Library", systemImage: AppTab.library.icon) }
                .tag(AppTab.library)
            SBTDailyDrillsView()
                .tabItem { Label("Drills", systemImage: AppTab.drills.icon) }
                .tag(AppTab.drills)
            ProfileView()
                .tabItem { Label("Profile", systemImage: AppTab.profile.icon) }
                .tag(AppTab.profile)
        }
    }

    private var iPadLayout: some View {
        HStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 18) {
                ScreenHeader(title: "SBT Game Reader", subtitle: "Read The Match")
                    .padding(.bottom, 8)
                ForEach(AppTab.allCases) { tab in
                    Button {
                        appState.selectedTab = tab
                    } label: {
                        HStack(spacing: 12) {
                            Image(systemName: tab.icon)
                                .frame(width: 24)
                            Text(tab.rawValue)
                                .font(.headline.weight(.bold))
                            Spacer()
                        }
                        .foregroundStyle(appState.selectedTab == tab ? .white : SBT.ink)
                        .padding(.horizontal, 14)
                        .frame(height: 48)
                        .background(appState.selectedTab == tab ? SBT.red : Color.clear)
                        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                    }
                    .buttonStyle(.plain)
                }
                Spacer()
                VStack(alignment: .leading, spacing: 4) {
                    Text("Read IQ")
                        .font(.caption.weight(.black))
                        .foregroundStyle(SBT.muted)
                    Text("\(appState.tacticalIQ)")
                        .font(.system(size: 38, weight: .black, design: .rounded))
                        .foregroundStyle(SBT.blue)
                }
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(SBT.soft)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            .padding(22)
            .frame(width: 286)
            .background(Color.white)

            Rectangle().fill(SBT.line).frame(width: 1)

            selectedView
                .frame(maxWidth: 980, maxHeight: .infinity)
                .padding(.horizontal, 32)
                .background(Color.white)
        }
    }

    @ViewBuilder
    private var selectedView: some View {
        switch appState.selectedTab {
        case .home: HomeView()
        case .lab: MatchLabSetupView()
        case .library: SBTReadVaultView()
        case .drills: SBTDailyDrillsView()
        case .profile: ProfileView()
        }
    }
}

struct ScrollScreen<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                content
            }
            .padding(.horizontal, 20)
            .padding(.top, 18)
            .padding(.bottom, 32)
        }
        .background(Color.white)
    }
}
