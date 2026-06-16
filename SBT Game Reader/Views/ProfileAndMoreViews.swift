import SwiftUI

struct ProfileView: View {
    @EnvironmentObject private var appState: SBTReaderState

    var body: some View {
        ScrollScreen {
            HStack {
                EmptyBackButton().opacity(0)
                Text("Profile")
                    .font(.headline.weight(.black))
                    .frame(maxWidth: .infinity)
                NavigationLink(value: Route.settings) {
                    Image(systemName: "gearshape.fill")
                        .foregroundStyle(SBT.ink)
                        .frame(width: 36, height: 36)
                }
            }
            VStack(spacing: 10) {
                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 66))
                    .foregroundStyle(SBT.red)
                Text("Read IQ")
                    .font(.caption.weight(.black))
                Text("\(appState.tacticalIQ)")
                    .font(.system(size: 42, weight: .black, design: .rounded))
                    .foregroundStyle(SBT.blue)
                Text("Student")
                    .font(.caption.weight(.bold))
                    .foregroundStyle(SBT.muted)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 18)

            SectionTitle(title: "Stats")
            stat("SBTMicroLessons Completed", "15")
            stat("Drills Completed", "32")
            stat("Current Streak", "\(appState.currentStreak) Days")

            HStack {
                SectionTitle(title: "Badges")
                Spacer()
                NavigationLink("View All", value: Route.achievements)
                    .font(.caption.weight(.black))
                    .foregroundStyle(SBT.red)
            }
            HStack(spacing: 14) {
                badge("shield.checkered", SBT.blue)
                badge("flame.fill", SBT.red)
                badge("scope", SBT.grass)
            }

            SectionTitle(title: "SBTMicroLessons")
            ForEach(featuredSBTMicroLessons) { lesson in
                NavigationLink(value: Route.lesson(lesson)) {
                    HStack {
                        Image(systemName: "doc.text.fill")
                            .foregroundStyle(SBT.red)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(lesson.sport.rawValue.uppercased())
                                .font(.caption2.weight(.black))
                                .foregroundStyle(SBT.red)
                            Text(lesson.title)
                                .font(.subheadline.weight(.black))
                                .foregroundStyle(SBT.ink)
                            Text(lesson.summary)
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(SBT.muted)
                                .lineLimit(1)
                        }
                        Spacer()
                    }
                    .padding(12)
                    .background(SBT.soft)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var featuredSBTMicroLessons: [SBTMicroLesson] {
        SportKind.allCases.compactMap { sport in
            SBTPlaybookAtlas.lessons.first { $0.sport == sport }
        }
    }

    private func stat(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title)
                .font(.subheadline.weight(.bold))
                .foregroundStyle(SBT.ink)
            Spacer()
            Text(value)
                .font(.subheadline.weight(.black))
        }
        .padding(.vertical, 6)
    }

    private func badge(_ icon: String, _ tint: Color) -> some View {
        Image(systemName: icon)
            .font(.title2.weight(.black))
            .foregroundStyle(.white)
            .frame(width: 62, height: 62)
            .background(tint)
            .clipShape(Hexagon())
    }
}

struct SBTMicroLessonDetailView: View {
    @EnvironmentObject private var appState: SBTReaderState
    let lesson: SBTMicroLesson

    var body: some View {
        ScrollScreen {
            HStack {
                EmptyBackButton()
                Text("SBTMicroLesson Detail")
                    .font(.headline.weight(.black))
                    .frame(maxWidth: .infinity)
                Color.clear.frame(width: 36, height: 36)
            }
            Text(lesson.title)
                .font(.system(size: 30, weight: .black, design: .rounded))
                .foregroundStyle(SBT.ink)
            Label(lesson.sport.rawValue, systemImage: lesson.sport.icon)
                .font(.caption.weight(.black))
                .foregroundStyle(SBT.red)
            Text(lesson.summary)
                .font(.headline.weight(.semibold))
                .foregroundStyle(SBT.muted)
            FieldDiagramView()
            SectionTitle(title: "Key Ideas")
            ForEach(lesson.points, id: \.self) { point in
                Label(point, systemImage: "checkmark.circle.fill")
                    .font(.headline.weight(.bold))
                    .foregroundStyle(SBT.ink)
            }
            PrimaryButton(title: "Complete SBTMicroLesson", icon: "checkmark") {
                appState.completeSBTMicroLesson()
            }
        }
        .navigationBarBackButtonHidden()
    }
}

struct SportsSelectorView: View {
    @EnvironmentObject private var appState: SBTReaderState

    var body: some View {
        ScrollScreen {
            HStack {
                EmptyBackButton()
                Text("Sports Selector")
                    .font(.headline.weight(.black))
                    .frame(maxWidth: .infinity)
                Color.clear.frame(width: 36, height: 36)
            }
            ForEach(SportKind.allCases) { sport in
                Button { appState.toggleSport(sport) } label: {
                    HStack {
                        Image(systemName: sport.icon)
                        Text(sport.rawValue)
                            .font(.headline.weight(.black))
                        Spacer()
                        Image(systemName: appState.selectedSports.contains(sport) ? "checkmark.circle.fill" : "circle")
                            .foregroundStyle(appState.selectedSports.contains(sport) ? SBT.red : SBT.muted)
                    }
                    .foregroundStyle(SBT.ink)
                    .padding(14)
                    .background(SBT.soft)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                .buttonStyle(.plain)
            }
        }
        .navigationBarBackButtonHidden()
    }
}

struct AchievementsView: View {
    var body: some View {
        ScrollScreen {
            HStack {
                EmptyBackButton()
                Text("Achievements")
                    .font(.headline.weight(.black))
                    .frame(maxWidth: .infinity)
                Color.clear.frame(width: 36, height: 36)
            }
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(1...12, id: \.self) { index in
                    VStack(spacing: 10) {
                        Image(systemName: index % 3 == 0 ? "shield.fill" : "star.fill")
                            .font(.title2.weight(.black))
                            .foregroundStyle(.white)
                            .frame(width: 58, height: 58)
                            .background(index % 2 == 0 ? SBT.blue : SBT.red)
                            .clipShape(Hexagon())
                        Text(["Reader", "Analyst", "Streak", "Press IQ"][index % 4])
                            .font(.caption.weight(.black))
                    }
                    .frame(maxWidth: .infinity)
                    .padding(14)
                    .background(SBT.soft)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                }
            }
        }
        .navigationBarBackButtonHidden()
    }
}

struct SettingsView: View {
    @EnvironmentObject private var appState: SBTReaderState

    var body: some View {
        ScrollScreen {
            HStack {
                EmptyBackButton()
                Text("Settings")
                    .font(.headline.weight(.black))
                    .frame(maxWidth: .infinity)
                Color.clear.frame(width: 36, height: 36)
            }
            NavigationLink(value: Route.sports) {
                row("Sports", "soccerball")
            }
            row("Local Progress", "lock.shield")
            row("Version 1.0", "info.circle")
            Button {
                appState.hasCompletedOnboarding = false
            } label: {
                row("Replay Onboarding", "arrow.counterclockwise")
            }
            .buttonStyle(.plain)
        }
        .navigationBarBackButtonHidden()
    }

    private func row(_ title: String, _ icon: String) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundStyle(SBT.red)
                .frame(width: 28)
            Text(title)
                .font(.headline.weight(.bold))
                .foregroundStyle(SBT.ink)
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundStyle(SBT.muted)
        }
        .padding(14)
        .background(SBT.soft)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

struct Hexagon: Shape {
    func path(in rect: CGRect) -> Path {
        let width = rect.width
        let height = rect.height
        return Path { path in
            path.move(to: CGPoint(x: width * 0.5, y: 0))
            path.addLine(to: CGPoint(x: width, y: height * 0.25))
            path.addLine(to: CGPoint(x: width, y: height * 0.75))
            path.addLine(to: CGPoint(x: width * 0.5, y: height))
            path.addLine(to: CGPoint(x: 0, y: height * 0.75))
            path.addLine(to: CGPoint(x: 0, y: height * 0.25))
            path.closeSubpath()
        }
    }
}
