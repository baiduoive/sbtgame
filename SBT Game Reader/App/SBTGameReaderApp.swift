import SwiftUI
import SBTSignalBridgeKit

@main
struct SBTGameReaderApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    @StateObject private var appState = SBTReaderState()

    var body: some Scene {
        WindowGroup {
            SBTSignalLaunchGate(configuration: .readerSignalPreset) {
                SBTReaderShellView()
                    .environmentObject(appState)
            }
        }
    }
}
