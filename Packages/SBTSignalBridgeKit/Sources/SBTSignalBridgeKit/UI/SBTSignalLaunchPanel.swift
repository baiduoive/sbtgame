import SwiftUI

#if canImport(UIKit)
public struct SBTSignalLaunchPanel: View {
    public let configuration: SBTSignalBridgeConfig
    @AppStorage("settings.language") private var preferredLanguage = "en"
    @State private var isLoading = false
    @State private var statusMessage: String?
    @State private var presentedDestination: SBTSignalDestinationSheet?

    public init(configuration: SBTSignalBridgeConfig) {
        self.configuration = configuration
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("Web Launch Check", systemImage: "camera.viewfinder")
                .font(.headline)
                .foregroundStyle(SBTSignalChrome.accent)

            Text("Sends the web launch check and continues with the server-provided destination when available.")
                .font(.subheadline)
                .foregroundStyle(SBTSignalChrome.secondaryText)
                .fixedSize(horizontal: false, vertical: true)

            Button {
                Task { await loadDestination() }
            } label: {
                HStack {
                    if isLoading {
                        ProgressView()
                            .tint(SBTSignalChrome.navy)
                    }
                    Text(isLoading ? "Checking..." : "Check and open")
                        .font(.headline)
                }
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(SBTSignalChrome.accent)
            .foregroundStyle(SBTSignalChrome.navy)
            .disabled(isLoading)

            if let statusMessage {
                Text(statusMessage)
                    .font(.footnote)
                    .foregroundStyle(SBTSignalChrome.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(SBTSignalChrome.card)
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        .fullScreenCover(item: $presentedDestination) { destination in
            NavigationStack {
                SBTSignalWebDeck(configuration: destination.configuration)
            }
        }
        .sbtSignalAudioAware()
    }

    @MainActor
    private func loadDestination() async {
        isLoading = true
        statusMessage = nil
        defer { isLoading = false }

        do {
            let client = SBTSignalProbeClient(configuration: configuration)
            let decision = try await client.loadDecision(preferredLanguage: preferredLanguage)

            guard decision.enabled else {
                statusMessage = "Server returned false. Continuing with the local app."
                return
            }

            guard let url = decision.url else {
                statusMessage = "Server returned true but did not include a URL."
                return
            }

            presentedDestination = SBTSignalDestinationSheet(
                configuration: configuration.resolvedDestination(url)
            )
        } catch {
            statusMessage = error.localizedDescription
        }
    }
}

public struct SBTSignalDestinationSheet: Identifiable {
    public let id = UUID()
    public let configuration: SBTSignalBridgeConfig

    public init(configuration: SBTSignalBridgeConfig) {
        self.configuration = configuration
    }
}
#endif
