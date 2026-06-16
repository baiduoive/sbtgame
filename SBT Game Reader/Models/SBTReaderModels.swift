import Foundation
import SwiftUI

enum SportKind: String, CaseIterable, Identifiable, Codable {
    case football = "Football"
    case basketball = "Basketball"
    case tennis = "Tennis"
    case volleyball = "Volleyball"
    case futsal = "Futsal"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .football: "soccerball"
        case .basketball: "basketball"
        case .tennis: "tennisball"
        case .volleyball: "volleyball"
        case .futsal: "figure.indoor.soccer"
        }
    }
}

enum SBTReadLane: String, CaseIterable, Identifiable {
    case attack = "Create"
    case defense = "Hold"
    case transition = "Flip"
    case mental = "Focus"

    var id: String { rawValue }
}

struct SBTReadGauge: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let value: Int
    let tint: ReaderTint
}

struct SBTMatchBrief: Identifiable, Hashable {
    let id = UUID()
    let sport: SportKind
    let title: String
    let subtitle: String
    let overview: String
    let highPressStrengths: [String]
    let counterStrengths: [String]
    let keyBattle: String
    let watchPoints: [String]
    let risks: [String]
    let meters: [SBTReadGauge]
}

struct SBTReadCard: Identifiable, Hashable {
    let id = UUID()
    let sport: SportKind
    let category: SBTReadLane
    let title: String
    let subtitle: String
    let description: String
    let whenWorks: String
    let whenFails: String
    let howToSpot: [String]
    let animationSteps: [String]
}

struct SBTLabScenario: Identifiable, Hashable {
    let id = UUID()
    let teamAStyle: String
    let teamBStyle: String
    let teamAShare: Int
    let keyBattles: [SBTReadGauge]
    let risks: [String]
    let opportunities: [String]
}

struct SBTReadDrill: Identifiable, Hashable {
    let id = UUID()
    let sport: SportKind
    let title: String
    let prompt: String
    let options: [String]
    let correctIndex: Int
    let why: [String]
    let xp: Int
}

struct SBTMicroLesson: Identifiable, Hashable {
    let id = UUID()
    let sport: SportKind
    let title: String
    let summary: String
    let points: [String]
}

enum ReaderTint: String, Hashable {
    case red
    case blue
    case green

    var color: Color {
        switch self {
        case .red: SBT.red
        case .blue: SBT.blue
        case .green: SBT.grass
        }
    }
}
