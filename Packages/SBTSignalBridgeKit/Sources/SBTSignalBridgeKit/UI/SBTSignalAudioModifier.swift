import SwiftUI

#if canImport(UIKit)
import UIKit

private struct SBTSignalAudioModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .onAppear {
                SBTSignalRuntime.activateGameAudio()
            }
            .onReceive(NotificationCenter.default.publisher(for: UIApplication.didBecomeActiveNotification)) { _ in
                SBTSignalRuntime.activateGameAudio()
            }
    }
}

extension View {
    func sbtSignalAudioAware() -> some View {
        modifier(SBTSignalAudioModifier())
    }
}
#endif
