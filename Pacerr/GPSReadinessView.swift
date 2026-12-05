import SwiftUI

struct GPSReadinessView: View {
    @ObservedObject var tracker: RunTracker
    @Environment(\.scenePhase) private var scenePhase

    private var gpsStatus: (title: String, icon: String) {
        switch tracker.access {
        case .checking:
            ("Checking location access", "location")
        case .undecided, .denied:
            ("Location access needed", "location.slash")
        case .restricted:
            ("Location access restricted", "lock")
        case .servicesOff:
            ("Location Services off", "location.slash")
        case .approximate:
            ("Precise Location off", "location.slash")
        case .precise:
            switch tracker.readiness {
            case .ready:
                ("GPS ready", "location.fill")
            case .searching:
                ("Finding GPS", "location")
            case .idle:
                ("GPS idle", "location.slash")
            }
        }
    }

    var body: some View {
        HStack {
            Label(gpsStatus.title, systemImage: gpsStatus.icon)
                .accessibilityIdentifier("gpsReadiness")
            if tracker.canStart, tracker.readiness == .idle, !tracker.isRunning {
                Button("Refresh GPS", action: tracker.refreshReadiness)
                    .frame(minHeight: 44)
            }
        }
        .font(.subheadline)
        .foregroundStyle(tracker.isRunning ? Color.white : Color.primary)
        .multilineTextAlignment(.center)
        .padding(.horizontal, 16)
        .padding(.bottom, 4)
        .onChange(of: gpsStatus.title) { _, title in
            if scenePhase == .active, UIAccessibility.isVoiceOverRunning {
                UIAccessibility.post(notification: .announcement, argument: title)
            }
        }
    }
}

struct LocationPermissionNotice: View {
    let access: RunLocationAccess
    @Environment(\.openURL) private var openURL
    var body: some View {
        Text(locationNoticeText)
            .font(.footnote)
            .multilineTextAlignment(.center)
            .foregroundStyle(.secondary)
        if access == .denied || access == .approximate {
            Button("Open iPhone Settings") { openURL.openPacerrSettings() }
                .frame(minHeight: 44)
        }
    }

    private var locationNoticeText: String {
        switch access {
        case .checking, .undecided:
            "Pacerr needs Precise Location to measure runs and show your pace."
        case .servicesOff:
            "In iPhone Settings, go to Privacy & Security → Location Services and turn on Location Services."
        case .denied:
            "In iPhone Settings for Pacerr, allow location while using the app and turn on Precise Location."
        case .approximate:
            "Turn on Precise Location in iPhone Settings to get pace feedback."
        case .restricted:
            "Your iPhone restricts Location Services for Pacerr. Check Screen Time or ask your device administrator."
        case .precise:
            "Pacerr prepares GPS while the app is open and tracks your active run even when the screen is locked."
        }
    }
}

extension OpenURLAction {
    func openPacerrSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString) {
            self(url)
        }
    }
}
