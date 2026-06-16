import SwiftUI

final class SBTReaderState: ObservableObject {
    @AppStorage("hasCompletedOnboarding") var hasCompletedOnboarding = false
    @AppStorage("selectedSports") private var selectedSportsRaw = "Football"
    @AppStorage("tacticalIQ") var tacticalIQ = 1250
    @AppStorage("currentStreak") var currentStreak = 7
    @Published var selectedTab: AppTab = .home
    @Published var path = NavigationPath()

    var selectedSports: Set<SportKind> {
        get {
            let values = selectedSportsRaw.split(separator: ",").map(String.init)
            return Set(values.compactMap(SportKind.init(rawValue:)))
        }
        set {
            selectedSportsRaw = newValue.map(\.rawValue).sorted().joined(separator: ",")
        }
    }

    func toggleSport(_ sport: SportKind) {
        var sports = selectedSports
        if sports.contains(sport) {
            sports.remove(sport)
        } else {
            sports.insert(sport)
        }
        if sports.isEmpty { sports.insert(.football) }
        selectedSports = sports
    }

    func completeSBTMicroLesson() {
        tacticalIQ += 10
        currentStreak = max(currentStreak, 7)
    }
}

enum AppTab: String, CaseIterable, Identifiable {
    case home = "Home"
    case lab = "Match Lab"
    case library = "Library"
    case drills = "Drills"
    case profile = "Profile"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .home: "house.fill"
        case .lab: "flask"
        case .library: "book.closed"
        case .drills: "scope"
        case .profile: "person.fill"
        }
    }
}
