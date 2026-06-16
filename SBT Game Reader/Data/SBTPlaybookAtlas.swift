import Foundation

enum SBTPlaybookAtlas {
    static var todaysStory: SBTMatchBrief {
        let day = Calendar.current.ordinality(of: .day, in: .era, for: Date()) ?? 0
        return dailyStories[day % dailyStories.count]
    }

    static func todaysStory(for sports: Set<SportKind>) -> SBTMatchBrief {
        let filtered = dailyStories.filter { sports.contains($0.sport) }
        let source = filtered.isEmpty ? dailyStories : filtered
        let day = Calendar.current.ordinality(of: .day, in: .era, for: Date()) ?? 0
        return source[day % source.count]
    }

    static let dailyStories: [SBTMatchBrief] = [
        // Football
        story(.football, "Red-Zone Squeeze vs Breakout Surge", "Two opposite styles. One battle.", "Red-zone squeeze tries to win the ball early. Breakout surge waits for the moment to strike fast.", "Midfield control vs space behind defense", ["First 10 minutes", "Space behind fullbacks", "Quick vertical passes", "Defensive line height", "Set-piece pressure"], 82, 74, 91, 63),
        story(.football, "Tempo Net vs Box Lock", "Patience meets compact defending.", "Tempo Net wants rhythm and clean angles. Low block protects the box and waits for a mistake.", "Half-space timing vs penalty box density", ["Switch Net speed", "Cutback lanes", "Third-man runs", "Penalty spot coverage", "Second balls"], 67, 88, 54, 72),
        story(.football, "Rail Stretch vs Center Lock", "Width tries to stretch the block.", "Wing play opens crossing and cutback lanes. Compact shape keeps the center protected.", "Wide overloads vs far-post coverage", ["Fullback height", "Winger body shape", "Near-post run", "Weak-side winger", "Counter after cross"], 76, 81, 69, 66),
        story(.football, "First-Pass Burst vs Middle Net", "Speed attacks before the block settles.", "Fast build up uses the first forward pass to break shape. Mid block tries to slow the next action.", "First vertical pass vs second-ball control", ["Center-back carry", "Pivot scanning", "Forward drop", "Runner timing", "Rest defense"], 84, 70, 88, 58),
        story(.football, "Ghost Nine Drop vs Shadow Mark", "Movement pulls defenders out.", "Ghost Nine Drop drops between lines to create confusion. Man marking must decide when to follow.", "Center-back discipline vs pocket space", ["Striker drop", "Center-back step", "Wide runner", "Free midfielder", "Back line spacing"], 73, 68, 79, 52),
        story(.football, "Five-Second Swarm vs Sky Outlet", "Immediate pressure meets escape routes.", "Five-Second Swarm attacks the first receiver. Long ball tries to bypass the crowd.", "Second balls vs aerial outlets", ["Nearest five seconds", "Landing zone", "Target forward", "Midfield squeeze", "Recovery angle"], 87, 71, 83, 55),

        // Basketball
        story(.basketball, "Screen Spark vs Rim Drop Net", "The screen creates the question.", "Screen Spark attacks the big defender's decision. Rim drop net protects the rim and dares the ball handler to win the middle.", "Pull-up pocket vs rim protection", ["Screen angle", "Guard's shoulder", "Big's depth", "Weak-side tag", "Corner shooter"], 78, 82, 74, 48),
        story(.basketball, "Empty Arc vs Help-Side Net", "Spacing stretches every rotation.", "Five out pulls rim protection away from the basket. Help defense must stunt without giving up rhythm threes.", "Drive lanes vs closeout distance", ["Corner spacing", "Slot cut", "Nail help", "Kick-out speed", "Second closeout"], 84, 70, 80, 55),
        story(.basketball, "Two-Three Shell vs Nail Touch", "The middle is the release valve.", "A 2-3 zone protects paint and corners. High-post touches force the zone to collapse and reveal the next pass.", "High-post catch vs low-man rotation", ["Free-throw line touch", "Baseline cutter", "Corner lift", "Short roll pass", "Rebound triangle"], 69, 86, 62, 71),
        story(.basketball, "Open-Floor Burst vs Matchup Fog", "Early offense before names are assigned.", "Transition push hunts cross-matches and late communication. The defense has to stop the ball first, then find shooters.", "Ball pressure vs rim sprint", ["First three steps", "Outlet lane", "Trailer three", "Paint touch", "Safety defender"], 91, 64, 88, 43),
        story(.basketball, "Hub Split vs Trap Pair", "The pass after the trap is the weapon.", "Post split uses cutters around a post catch. Double team tries to force the ball out before the split becomes dangerous.", "Post vision vs cutter timing", ["Entry angle", "First cutter", "Top shooter", "Baseline help", "Skip pass"], 72, 77, 68, 52),
        story(.basketball, "Backscreen Spark vs Switch Net", "A screen behind the screen.", "Backscreen spark adds a back screen on the rolling big. Switch Net defense must communicate three actions in one moment.", "Back screen vs switch call", ["Back screener", "Roll lane", "Guard reject", "Corner shake", "Low-man tag"], 83, 73, 79, 50),

        // Tennis
        story(.tennis, "Forehand Hammer vs Backhand Pin", "Pressure repeats until the court opens.", "A heavy forehand pattern pins the opponent's weaker wing. The backhand corner must absorb depth and avoid short replies.", "Depth control vs open-court change", ["Serve plus one", "Opponent contact point", "Recovery step", "Inside-out angle", "Change down the line"], 80, 66, 72, 40),
        story(.tennis, "Wide Serve Pull vs Early Return Bite", "Angle tries to own the point early.", "Wide serve pulls the receiver off court. Early return shortens reaction time and keeps the server from stepping inside.", "Serve angle vs return timing", ["Server toss", "Receiver position", "First step", "Open court", "Next ball height"], 86, 70, 75, 38),
        story(.tennis, "Feather Short vs Baseline Shelter Position", "Short space punishes deep comfort.", "A drop shot works when the opponent is pinned behind the baseline. Deep court position gives time for heavy balls but exposes the front court.", "Disguise vs first sprint", ["Opponent depth", "Racket preparation", "Ball height", "Recovery path", "Passing option"], 64, 72, 82, 35),
        story(.tennis, "Net Claim vs Pass Lane Map", "Forward pressure compresses decisions.", "Net rush takes time away after a strong approach. Passing lanes require balance and a clear target under pressure.", "Approach quality vs passing angle", ["Approach depth", "Net position", "Opponent balance", "Lob threat", "First volley"], 77, 68, 76, 36),
        story(.tennis, "Crosscourt Rail vs Line Flip", "Safety builds the point.", "Crosscourt rallies give margin and time. The line change is powerful only when the opponent's recovery is late.", "Margin vs timing trigger", ["Ball height", "Outside foot", "Recovery center", "Open line", "Error risk"], 70, 74, 60, 32),
        story(.tennis, "Second-Serve Jump vs Body Jam Serve", "Pressure starts before the rally.", "A second-serve jump steps inside the baseline. Body jam serve jams the receiver and reduces clean swing paths.", "Contact point vs jammed return", ["Serve speed", "Receiver stance", "Backswing space", "First ball direction", "Server recovery"], 82, 69, 78, 34),

        // Volleyball
        story(.volleyball, "Heat Serve vs Seam Lock Receive", "The serve attacks uncertainty.", "Power serve targets the seam between passers. Receive structure must define responsibility before the ball crosses the net.", "Serving pressure vs first contact clarity", ["Server target", "Passer overlap", "Caller voice", "Setter location", "Attack tempo"], 88, 72, 67, 61),
        story(.volleyball, "Flash Middle vs Patient Read Wall", "Tempo drills the first jump.", "Quick middle scores before the block is organized. Read block waits for the setter and removes the obvious lane.", "Setter speed vs blocker patience", ["Pass quality", "Middle approach", "Setter shoulders", "Block timing", "Backcourt base"], 81, 78, 70, 58),
        story(.volleyball, "Backline Pipe vs Edge Floor Net", "Back-row speed through the center.", "Pipe attack hides behind front-row movement. Perimeter defense must keep the middle corridor protected.", "Back-row approach vs libero position", ["Pipe footwork", "Front decoy", "Block commit", "Libero depth", "Transition cover"], 79, 74, 76, 52),
        story(.volleyball, "Soft-Touch Steal vs Deep Defense", "Soft touch beats deep balance.", "Tip game punishes defenders sitting too far back. Deep defense wants to control heavy swings and transition cleanly.", "Short court read vs attack disguise", ["Hitter wrist", "Block hands", "Defender weight", "Setter cover", "Free-ball shape"], 63, 83, 58, 55),
        story(.volleyball, "Slide Lane vs Triple Wall", "Lateral speed moves the block.", "Slide attack creates a moving target for the middle. Triple block compresses space if the pass is predictable.", "Middle route vs outside close", ["Setter release", "Middle start", "Antenna distance", "Block footwork", "Cover line"], 76, 80, 69, 57),
        story(.volleyball, "Drift Serve vs Platform Compass", "Movement wins without power.", "Float serve creates late movement and awkward platforms. Clean angles turn a difficult serve into a stable offense.", "Ball movement vs passer platform", ["Serve toss", "Ball drift", "Platform angle", "Setter zone", "First-tempo availability"], 74, 75, 62, 64),

        // Futsal
        story(.futsal, "Red-Zone Squeeze vs Fly-Keeper Loop", "Pressure meets one extra passer.", "Red-zone squeeze hunts rushed touches near the sideline. Fly-keeper loop creates a 5v4 possession that can break pressure or lose the game in one pass.", "Press trap vs extra-man escape", ["Keeper position", "Sideline trap", "Pivot screen", "Back-post run", "Empty-goal risk"], 86, 68, 90, 44),
        story(.futsal, "Pivot Anchor vs Front Pin", "The pivot is a wall and a trigger.", "Pivot play uses body position to connect attacks. Front marking denies the first pass and forces rotations to create a new angle.", "Pivot seal vs defender contact", ["Pivot shoulder", "Pass angle", "Third-man run", "Defender side", "Layoff timing"], 78, 75, 81, 42),
        story(.futsal, "Three-One Anchor vs Zero-Pivot Wheel", "Structure against constant movement.", "A 3-1 shape gives a clear pivot reference. 4-0 rotation removes fixed positions and asks defenders to pass marks cleanly.", "Reference point vs rotation handoffs", ["Pivot depth", "Backline spacing", "Rotation speed", "Switch Net call", "Weak-side cut"], 73, 80, 76, 39),
        story(.futsal, "Sideline Spark vs Box Zone Lock", "The sideline is a set-piece weapon.", "Kick-in routines create quick two-player advantages. Zonal box protects central shots and back-post cuts.", "First screen vs back-post protection", ["Ball placement", "Screen angle", "Runner delay", "Shot lane", "Second ball"], 72, 77, 64, 86),
        story(.futsal, "Loose-Ball Clamp vs Direct Exit Pass", "Every loose touch is dangerous.", "Loose-Ball Clamp tries to win the ball before the opponent can face forward. Direct outlet looks for the pivot or runner immediately.", "First pressure vs outlet body shape", ["Nearest defender", "Outlet lane", "Pivot contact", "Support distance", "Recovery sprint"], 84, 70, 88, 41),
        story(.futsal, "Far-Post Ghost vs Ball-Lock Blindspot", "The finish arrives behind attention.", "Back-post attack punishes defenders who only see the ball. Good defense checks shoulders and protects the far side early.", "Far-post run vs shoulder scan", ["Winger head up", "Far runner", "Defender hips", "Pass speed", "Tap-in lane"], 83, 67, 82, 46)
    ]

    static let teamAStyles = ["Red-Zone Squeeze", "Tempo Net", "Rail Stretch", "Screen Spark", "Empty Arc", "Forehand Hammer", "Wide Serve Pull", "Heat Serve", "Flash Middle", "Pivot Anchor", "Fly-Keeper Loop"]
    static let teamBStyles = ["Breakout Surge", "Box Lock", "Rim Drop Net", "Two-Three Shell", "Early Return Bite", "Baseline Shelter", "Seam Lock Receive", "Patient Read Wall", "Front Pin", "Zero-Pivot Wheel"]
    static let modifiers = ["Strong wings", "Weak defense line", "Set-piece threat", "High tempo", "Serve pressure", "Transition speed", "Late-game risk", "Communication gap"]

    static let matchScenarios: [SBTLabScenario] = teamAStyles.flatMap { a in
        teamBStyles.map { b in
            let seed = abs((a + b).hashValue)
            let share = 50 + seed % 19
            return SBTLabScenario(
                teamAStyle: a,
                teamBStyle: b,
                teamAShare: share,
                keyBattles: [
                    SBTReadGauge(title: "Control Zone", value: 58 + seed % 28, tint: .red),
                    SBTReadGauge(title: "Defensive Shape", value: 55 + seed % 31, tint: .blue),
                    SBTReadGauge(title: "Transition Threat", value: 52 + seed % 34, tint: .red)
                ],
                risks: sportRisks(seed: seed),
                opportunities: sportOpportunities(seed: seed)
            )
        }
    }

    static let readCards: [SBTReadCard] = SportKind.allCases.flatMap { sport in
        SBTReadLane.allCases.flatMap { category in
            readCardNames[sport]![category]!.enumerated().map { offset, name in
                SBTReadCard(
                    sport: sport,
                    category: category,
                    title: name,
                    subtitle: readCardSubtitles[sport]![category]![offset % readCardSubtitles[sport]![category]!.count],
                    description: readCardDescriptions[sport]![category]!,
                    whenWorks: "Works when the first cue is recognized early and the next action is connected, not isolated.",
                    whenFails: "Fails when spacing, timing or communication breaks before the second action arrives.",
                    howToSpot: sportSpottingCues[sport]![category]!,
                    animationSteps: ["Set the starting shape", "Find the trigger cue", "Read the opponent reaction", "Choose the next advantage"]
                )
            }
        }
    }

    static let drills: [SBTReadDrill] = SportKind.allCases.flatMap { sport in
        (1...12).map { index in
            let pack = drillPacks[sport]![index % drillPacks[sport]!.count]
            return SBTReadDrill(
                sport: sport,
                title: pack.title,
                prompt: pack.prompt,
                options: pack.options,
                correctIndex: pack.correctIndex,
                why: pack.why,
                xp: 10 + (index % 3) * 5
            )
        }
    }

    static let lessons: [SBTMicroLesson] = SportKind.allCases.flatMap { sport in
        lessonPacks[sport]!.map { pack in
            SBTMicroLesson(sport: sport, title: pack.title, summary: pack.summary, points: pack.points)
        }
    }

    static func scenario(teamA: String, teamB: String) -> SBTLabScenario {
        matchScenarios.first { $0.teamAStyle == teamA && $0.teamBStyle == teamB } ?? matchScenarios[0]
    }

    private static func story(_ sport: SportKind, _ title: String, _ subtitle: String, _ overview: String, _ battle: String, _ watch: [String], _ a: Int, _ d: Int, _ t: Int, _ s: Int) -> SBTMatchBrief {
        SBTMatchBrief(
            sport: sport,
            title: title,
            subtitle: subtitle,
            overview: overview,
            highPressStrengths: strengths(for: sport, attacking: true),
            counterStrengths: strengths(for: sport, attacking: false),
            keyBattle: battle,
            watchPoints: watch,
            risks: risks(for: sport),
            meters: [
                SBTReadGauge(title: meterLabels(for: sport)[0], value: a, tint: .red),
                SBTReadGauge(title: meterLabels(for: sport)[1], value: d, tint: .blue),
                SBTReadGauge(title: meterLabels(for: sport)[2], value: t, tint: .blue),
                SBTReadGauge(title: meterLabels(for: sport)[3], value: s, tint: .red)
            ]
        )
    }

    private static func meterLabels(for sport: SportKind) -> [String] {
        switch sport {
        case .football, .futsal: ["Attack Speed", "Defense Shape", "Transition Threat", "Set Pieces"]
        case .basketball: ["Shot Quality", "Rim Protection", "Transition Threat", "Spacing"]
        case .tennis: ["Point Pressure", "Court Coverage", "Tempo Threat", "Serve Value"]
        case .volleyball: ["Attack Tempo", "Block Shape", "Transition Threat", "Serve Pressure"]
        }
    }

    private static func strengths(for sport: SportKind, attacking: Bool) -> [String] {
        switch (sport, attacking) {
        case (.football, true): ["Win ball high", "Quick attacks", "Control tempo"]
        case (.football, false): ["Exploit space", "Fast transitions", "High efficiency"]
        case (.basketball, true): ["Create paint touch", "Force rotations", "Open corner threes"]
        case (.basketball, false): ["Protect the rim", "Control rebounds", "Run off misses"]
        case (.tennis, true): ["Own court position", "Attack weak wing", "Change direction with purpose"]
        case (.tennis, false): ["Absorb pace", "Reset with depth", "Counter into open court"]
        case (.volleyball, true): ["Speed up the setter", "Stress seams", "Create one-on-one swings"]
        case (.volleyball, false): ["Read the hitter", "Shape the block", "Turn digs into transition"]
        case (.futsal, true): ["Use quick rotations", "Find the pivot", "Attack back post"]
        case (.futsal, false): ["Trap the sideline", "Protect central lane", "Counter into empty space"]
        }
    }

    private static func risks(for sport: SportKind) -> [String] {
        switch sport {
        case .football: ["Open space behind pressure", "Late recovery runs", "Weak far-post coverage"]
        case .basketball: ["Overhelp from corner", "Slow second closeout", "Lost defensive rebound"]
        case .tennis: ["Short recovery step", "Change direction too early", "Second serve pressure"]
        case .volleyball: ["Unclear seam call", "Late block close", "Free ball without shape"]
        case .futsal: ["Empty goal exposure", "Missed back-post runner", "Pivot turns under no pressure"]
        }
    }

    private static func sportRisks(seed: Int) -> [String] {
        let all = ["Late recovery runs", "Weak-side overload", "Poor communication", "Second action lost", "Bad body shape", "Forced decision"]
        return (0..<3).map { all[(seed + $0) % all.count] }
    }

    private static func sportOpportunities(seed: Int) -> [String] {
        let all = ["Early pressure", "Quick switch", "Back-side cut", "Clean first touch", "Tempo change", "Set-piece pressure"]
        return (0..<3).map { all[(seed + $0 + 2) % all.count] }
    }

    private static let readCardNames: [SportKind: [SBTReadLane: [String]]] = [
        .football: [
            .attack: ["Red-Zone Squeeze", "Overload", "Ghost Nine Drop", "Wing Rotation", "First-Pass Burst", "Crossing Game", "Direct Attack", "Third-Man Run"],
            .defense: ["Box Lock", "Middle Net", "Shadow Mark", "Zonal Defense", "Center Lock", "Back Five", "Cover Shadow", "Rest Defense"],
            .transition: ["Breakout Surge", "Five-Second Swarm", "Quick Recovery", "Direct Vertical Play", "Second Ball", "Press Escape", "Early Switch", "Recovery Sprint"],
            .mental: ["Momentum", "Pressure", "Risk Control", "Game Tempo", "Late Push", "Composure", "Lead Protection", "Focus Reset"]
        ],
        .basketball: [
            .attack: ["Screen Spark", "Backscreen Spark", "Empty Arc", "Horns Set", "Hub Split", "Dribble Handoff", "Stack Action", "Ghost Screen"],
            .defense: ["Rim Drop Net", "Switch Net Everything", "Two-Three Shell", "Box And One", "Ice Coverage", "Weak-Side Tag", "Closeout Chain", "Rebound Triangle"],
            .transition: ["Outlet Push", "Rim Run", "Trailer Three", "Drag Screen", "Cross-Match Hunt", "Early Seal", "Safety Balance", "Second Wave"],
            .mental: ["Shot Discipline", "Foul Control", "Run Management", "Timeout Reset", "Clock Pressure", "Momentum Stopper", "Endgame Spacing", "Confidence Shot"]
        ],
        .tennis: [
            .attack: ["Serve Plus One", "Inside-Out Forehand", "Backhand Lock", "Net Approach", "Feather Short Cue", "Return Attack", "Angle Creation", "Forehand Runaround"],
            .defense: ["Deep Reset", "Body Jam Serve Receive", "Neutral Crosscourt", "Lob Recovery", "Slice Absorb", "Court Recenter", "High Ball Defense", "Passing Lane"],
            .transition: ["Short Ball Step-In", "Defense To Net", "Line Flip", "Return Plus One", "Approach Follow", "Open-Court Finish", "Tempo Drop", "Depth Recovery"],
            .mental: ["Break Point Plan", "Tiebreak Risk", "Serve Routine", "Error Reset", "Wind Adaptation", "Scoreboard Pressure", "Signal Patience", "Momentum Hold"]
        ],
        .volleyball: [
            .attack: ["Flash Middle", "Backline Pipe", "Slide Lane", "Outside Tool", "Back-Row Combo", "Setter Dump", "Tempo Spread", "Bic Channel"],
            .defense: ["Patient Read Wall", "Commit Block", "Seam Lock Receive", "Edge Floor Net", "Rotational Base", "Tip Coverage", "Line Defense", "Cross-Court Dig"],
            .transition: ["Dig To Swing", "Free-Ball Shape", "Recycle Cover", "Out-Of-System High Ball", "Serve Run", "Block Touch Transition", "Setter Chase", "Quick Reset"],
            .mental: ["Side-Out Calm", "Serve Pressure", "Set Point Choice", "Error Response", "Communication Call", "Rotation Confidence", "Run Stopper", "Tempo Trust"]
        ],
        .futsal: [
            .attack: ["Pivot Anchor", "Zero-Pivot Wheel", "Back-Post Run", "Wall Pass", "Fly-Keeper Loop", "Sideline Spark", "Diagonal Rotation", "Third-Man Layoff"],
            .defense: ["Sideline Trap", "Front Pin", "Box Zone Lock", "Press Trigger", "Back-Post Scan", "Low 2-2 Block", "Keeper Coverage", "Pivot Denial"],
            .transition: ["Loose-Ball Clamp", "Direct Exit Pass", "Fast Break 3v2", "Recovery Line", "Empty Goal Risk", "First Pass Escape", "Second Ball Press", "Back-Post Counter"],
            .mental: ["Foul Count Control", "Last Minute Risk", "Tempo Freeze", "Bench Rotation", "Pressure Timeout", "Lead Management", "Aggressive Reset", "Confidence Touch"]
        ]
    ]

    private static let readCardSubtitles: [SportKind: [SBTReadLane: [String]]] = [
        .football: categorySubtitles("Create football advantage", "Protect compact football zones", "Win the first football transition", "Read match state clearly"),
        .basketball: categorySubtitles("Generate efficient shots", "Remove easy paint and corner looks", "Attack before matchups settle", "Control score, clock and rhythm"),
        .tennis: categorySubtitles("Build points with repeatable pressure", "Recover court position under stress", "Turn neutral balls into advantage", "Choose risk by score"),
        .volleyball: categorySubtitles("Create cleaner hitting lanes", "Shape block and floor defense", "Convert contact into attack", "Stay clear during scoring runs"),
        .futsal: categorySubtitles("Use rotations in tight spaces", "Deny pivot and back post", "Exploit the first open lane", "Manage fouls, time and pressure")
    ]

    private static let readCardDescriptions: [SportKind: [SBTReadLane: String]] = [
        .football: descriptions("Football creation signals are about spacing, body shape and when the next runner appears.", "Football holding signals are about compact distances, pressure direction and box protection.", "Football transitions are decided by first pass, nearest pressure and recovery angles.", "Football focus signals help read momentum, score state and risk."),
        .basketball: descriptions("Basketball creation signals create paint touches, open threes or mismatches.", "Basketball holding signals protect the rim, finish possessions and rotate with discipline.", "Basketball transitions punish poor floor balance before the defense can match up.", "Basketball focus signals manage runs, shot selection and clock pressure."),
        .tennis: descriptions("Tennis creation signals build pressure through serve location, depth and court geometry.", "Tennis holding signals buy time without giving away the next attack.", "Tennis transitions are the moments when a neutral rally becomes a finishing chance.", "Tennis focus signals keep tactics stable under score pressure."),
        .volleyball: descriptions("Volleyball creation signals use pass quality, setter tempo and hitter routes.", "Volleyball holding signals connect serve receive, block shape and floor coverage.", "Volleyball transitions turn digs, touches and free balls into organized swings.", "Volleyball focus signals protect communication through scoring runs."),
        .futsal: descriptions("Futsal creation signals create lanes in tiny spaces through rotations and pivot play.", "Futsal holding signals deny central turns and protect the back post.", "Futsal transitions are explosive because the goal is always close.", "Futsal focus signals control fouls, substitutions and late-game risk.")
    ]

    private static let sportSpottingCues: [SportKind: [SBTReadLane: [String]]] = [
        .football: cues("Receiver body shape", "Support triangle", "Defensive line height", "Free weak-side runner"),
        .basketball: cues("Screen angle", "Low-man position", "Corner spacing", "Second closeout"),
        .tennis: cues("Contact point", "Court position", "Recovery step", "Opponent balance"),
        .volleyball: cues("Pass quality", "Setter shoulders", "Block footwork", "Defender base"),
        .futsal: cues("Pivot shoulder", "Sideline pressure", "Back-post scan", "Keeper position")
    ]

    private static func categorySubtitles(_ attack: String, _ defense: String, _ transition: String, _ mental: String) -> [SBTReadLane: [String]] {
        [.attack: [attack], .defense: [defense], .transition: [transition], .mental: [mental]]
    }

    private static func descriptions(_ attack: String, _ defense: String, _ transition: String, _ mental: String) -> [SBTReadLane: String] {
        [.attack: attack, .defense: defense, .transition: transition, .mental: mental]
    }

    private static func cues(_ a: String, _ b: String, _ c: String, _ d: String) -> [SBTReadLane: [String]] {
        [.attack: [a, b, c, d], .defense: [a, b, c, d], .transition: [a, b, c, d], .mental: [a, b, c, d]]
    }

    private static let drillPacks: [SportKind: [(title: String, prompt: String, options: [String], correctIndex: Int, why: [String])]] = [
        .football: [
            ("Decode The Signal", "Which SBT football signal is live?", ["Red-Zone Squeeze", "Box Lock", "Ghost Nine Drop", "Direct Attack"], 0, ["Forwards close center-backs", "Midfield blocks the pivot", "Fullbacks are ready to jump"]),
            ("Find The Open Channel", "Where is the next dangerous space?", ["Far post", "Center circle", "Goalkeeper feet", "Own corner"], 0, ["Ball-side defenders collapse", "Weak-side winger is unmarked", "Crossing lane is open"]),
            ("Build The Breakout", "What signal is the first pass after regain?", ["Wide runner", "Back to goalkeeper", "Square into pressure", "Slow dribble"], 0, ["Wide lane is free", "Defense is still stepping up", "One pass breaks the block"])
        ],
        .basketball: [
            ("Decode The Screen", "What coverage is the defense using?", ["Drop", "Full court press", "Back five", "Serve receive"], 0, ["Big defender stays near paint", "Guard trails over screen", "Mid-range pocket opens"]),
            ("Find The Clean Look", "Which option is highest value?", ["Corner three", "Long contested two", "Early fadeaway", "Crowded post"], 0, ["Help comes from corner", "Kick-out is clean", "Closeout is late"]),
            ("Break The Run", "What stabilizes the next possession?", ["Paint touch", "Quick logo shot", "Forced pass", "No screen"], 0, ["Paint touch collapses defense", "It slows the run", "Rebound shape improves"])
        ],
        .tennis: [
            ("Decode The Rally", "What pattern is building pressure?", ["Forehand to backhand", "Random drop shots", "No recovery", "Serve volley only"], 0, ["Depth pins weak wing", "Opponent contact point is late", "Open court appears after repetition"]),
            ("Pick The Serve Key", "What serve protects break point?", ["Body jam serve", "Underarm risk", "Flat second serve", "No target"], 0, ["Body jam serve jams swing", "Return angle shrinks", "First ball is predictable"]),
            ("Claim The Short Ball", "Where should the player move after approach?", ["Inside the court", "Behind baseline", "Into doubles alley", "No recovery"], 0, ["Short ball creates forward chance", "Net pressure takes time away", "Passing lanes shrink"])
        ],
        .volleyball: [
            ("Track The Setter Cue", "What signal is the fastest threat?", ["Quick middle", "Deep free ball", "Backcourt reset", "Static block"], 0, ["Pass is in system", "Middle is loaded", "Setter shoulders stay central"]),
            ("Lock The Receive Seam", "What solves seam pressure?", ["Name one passer", "Both wait", "Move setter away", "No call"], 0, ["Seam needs ownership", "Platform becomes stable", "Setter gets a playable ball"]),
            ("Build The Swingback", "What comes after a controlled dig?", ["Organized swing", "Panic free ball", "No cover", "Late call"], 0, ["Setter can locate", "Hitter gets approach", "Cover is already set"])
        ],
        .futsal: [
            ("Decode The Rotation", "Which SBT futsal signal is live?", ["4-0 rotation", "Tennis rally", "Two-Three Shell", "Deep cross"], 0, ["No fixed pivot", "Players exchange lanes", "Defenders must hand off marks"]),
            ("Guard The Finish Lane", "Which run must be tracked?", ["Back-post run", "Half-court trailer", "Baseline cutter", "Serve target"], 0, ["Defenders watch ball", "Far post is open", "One pass creates tap-in"]),
            ("Activate The Pivot", "What makes pivot play work?", ["Body seal", "Long baseline rally", "Slow back pass", "Random shot"], 0, ["Pivot protects ball", "Layoff creates third-man run", "Defender is pinned"])
        ]
    ]

    private static let lessonPacks: [SportKind: [(title: String, summary: String, points: [String])]] = [
        .football: [
            ("Why teams press high", "Pressing is a way to attack before possession is secured.", ["Trigger the bad touch", "Close the nearest lane", "Protect space behind"]),
            ("How breakout surges start", "Counters need a clean first pass and a runner ahead of the ball.", ["Win it facing forward", "Pass before pressure arrives", "Attack the weak side"]),
            ("Reading defensive lines", "Line height tells you where the dangerous pass is.", ["Check pressure on passer", "Track runner timing", "Notice goalkeeper position"]),
            ("Using width properly", "Width stretches the block but needs support inside.", ["Pin the fullback", "Create underlap", "Protect rest defense"]),
            ("Understanding low blocks", "Low blocks protect the box and ask you to solve patience.", ["Avoid forced crosses", "Move the block", "Attack cutbacks"]),
            ("Building the counter", "A counter is a race between first pass and recovery shape.", ["Secure first touch", "Run outside defender", "Finish before reset"])
        ],
        .basketball: [
            ("Screen Spark reads", "Every screen asks the ball handler to read two defenders.", ["Read the big", "Use the screen angle", "Find the low-man"]),
            ("Spacing in five out", "Spacing is valuable because it stretches help decisions.", ["Keep corners filled", "Drive after advantage", "Pass before the second help"]),
            ("How to beat zone", "Zones break when the ball reaches the middle with cutters ready.", ["Touch high post", "Cut baseline", "Crash weak side"]),
            ("Transition defense basics", "The first job is stopping the ball, then matching shooters.", ["Sprint to rim", "Point and talk", "Find corners"]),
            ("Endgame shot quality", "Late-game offense needs patience without losing aggression.", ["Know clock", "Get paint touch", "Avoid bailout shots"]),
            ("Rebound control", "Tempo Nets end only when the rebound is secured.", ["Hit first", "Find long rebounds", "Outlet with vision"])
        ],
        .tennis: [
            ("Serve plus one", "A serve is strongest when the next shot is already planned.", ["Choose serve target", "Expect return lane", "Attack first open court"]),
            ("Building a rally pattern", "Repeat pressure until the opponent gives a shorter ball.", ["Play with margin", "Watch contact point", "Change direction on balance"]),
            ("Break point decisions", "Pressure points reward clear targets, not panic power.", ["Use routine", "Pick high-percentage serve", "Recover early"]),
            ("Defending with depth", "Deep neutral balls reset time and court position.", ["Lift with margin", "Recover center", "Avoid short middle"]),
            ("Net approach timing", "Approach only when the ball quality supports forward movement.", ["Approach deep", "Cover line first", "Read lob early"]),
            ("Momentum after errors", "One mistake should not erase the pattern.", ["Reset breathing", "Return to target", "Accept long rallies"])
        ],
        .volleyball: [
            ("Serve receive seams", "Seams are solved before the serve with responsibility and voice.", ["Name owner", "Hold platform", "Give setter height"]),
            ("Middle tempo", "Quick attacks depend on pass quality and setter disguise.", ["Load early", "Watch shoulders", "Stay available"]),
            ("Block and defense link", "The block does not need to stop every ball; it shapes the dig.", ["Take line or cross", "Set defensive base", "Transition after touch"]),
            ("Out-of-system choices", "Bad passes still need organized, hittable solutions.", ["High outside ball", "Cover hitter", "Reset for next contact"]),
            ("Serving under pressure", "Controlled aggression beats low-percentage panic.", ["Pick target", "Keep routine", "Serve the seam"]),
            ("Stopping scoring runs", "Runs stop through first-contact quality and clean talk.", ["Slow the breath", "Clarify rotation", "Win one side-out"])
        ],
        .futsal: [
            ("Pivot body shape", "The pivot turns pressure into a platform for the next runner.", ["Seal defender", "Show safe foot", "Lay off quickly"]),
            ("Back-post discipline", "Most easy futsal goals appear behind ball-watching defenders.", ["Scan far side", "Track runner", "Protect tap-in lane"]),
            ("Fly-keeper loop risk", "The extra player is useful only with rest defense and clean passes.", ["Keep passing triangle", "Avoid central loss", "Know empty-goal risk"]),
            ("Kick-in routines", "Sideline restarts can create immediate shots or back-post passes.", ["Screen first defender", "Delay runner", "Prepare second ball"]),
            ("Foul count control", "Tactical aggression changes when the foul count rises.", ["Press with feet set", "Avoid cheap contact", "Force wide choices"]),
            ("Late-game futsal", "Small spaces make every late decision bigger.", ["Manage clock", "Use safe side", "Choose shot quality"])
        ]
    ]
}
