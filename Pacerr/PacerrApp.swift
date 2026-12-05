import SwiftUI

@main
struct PacerrApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct ContentView: View {
    @State private var settings = AppSettings.load()
    @State private var showsSettings = false

    private var savedSettings: Binding<AppSettings> {
        Binding { settings } set: { updated in
            settings = updated
            updated.save()
        }
    }

    var body: some View {
        RunScreen(settings: savedSettings) { showsSettings = true }
            .sheet(isPresented: $showsSettings) {
                SettingsView(settings: savedSettings)
                    .preferredColorScheme(.light)
            }
    }
}

private struct RunScreen: View {
    @Binding var settings: AppSettings
    let openSettings: () -> Void

    @StateObject private var tracker = RunTracker()
    @State private var showsLocationReminder = false
    @Environment(\.openURL) private var openURL
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.locale) private var locale

    private let pageBackground = Color(red: 0.95, green: 0.96, blue: 0.93)
    private let actionColor = Color(red: 0.10, green: 0.43, blue: 0.24)

    private var activeRun: ActiveRunView {
        ActiveRunView(tracker: tracker, settings: settings)
    }

    var body: some View {
        VStack(spacing: 0) {
            screenHeader
            GPSReadinessView(tracker: tracker)
            if let summary = tracker.completedSummary {
                summaryView(summary)
            } else if tracker.isRunning {
                activeRun
            } else {
                setupView
            }
        }
        .background {
            (tracker.isRunning ? activeRun.backgroundColor : pageBackground)
                .ignoresSafeArea()
        }
        .preferredColorScheme(tracker.isRunning ? .dark : .light)
        .onChange(of: scenePhase, initial: true) { _, phase in
            #if DEBUG
                RunDiagnostics.record("scene_phase state=\(phase)")
            #endif
            tracker.setForeground(phase == .active)
        }
        .onChange(of: tracker.startupAccess) { _, access in
            if access == .denied {
                showsLocationReminder = true
                #if DEBUG
                    RunDiagnostics.record("location_recovery_reminder")
                #endif
            }
        }
        .alert("Location Access Is Off", isPresented: $showsLocationReminder) {
            Button("Open iPhone Settings") { openURL.openPacerrSettings() }
            Button("Not Now", role: .cancel) { showsLocationReminder = false }
        } message: {
            Text(
                "Allow location while using Pacerr and turn on Precise Location to start a pace run."
            )
        }
        #if DEBUG
        .onReceive(NotificationCenter.default
            .publisher(for: UIApplication.protectedDataWillBecomeUnavailableNotification))
        { _ in
            RunDiagnostics.record("protected_data_unavailable")
        }
        .onReceive(NotificationCenter.default
            .publisher(for: UIApplication.protectedDataDidBecomeAvailableNotification))
        { _ in
            RunDiagnostics.record("protected_data_available")
        }
        #endif
    }

    private var screenHeader: some View {
        let title = tracker.isRunning ? "Run in progress" : (tracker.completedSummary == nil ? "Pacerr" : "Run Summary")
        return Text(title)
            .font(.headline)
            .multilineTextAlignment(.center)
            .accessibilityAddTraits(.isHeader)
            .padding(.horizontal, 56)
            .frame(maxWidth: .infinity, minHeight: 52)
            .overlay(alignment: .topTrailing) {
                Button(action: openSettings) {
                    Label("Settings", systemImage: "gearshape")
                        .labelStyle(.iconOnly)
                        .font(.system(size: 22, weight: .medium))
                        .frame(width: 48, height: 48)
                        .background(tracker.isRunning ? .black.opacity(0.2) : .white.opacity(0.8), in: Circle())
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("appSettings")
                .padding(.top, 2)
            }
            .foregroundStyle(tracker.isRunning ? .white : .primary)
            .padding(.horizontal, 16)
    }

    private var setupView: some View {
        let target = settings.rateSelection.target
        return ScrollView {
            VStack(spacing: 18) {
                VStack(alignment: .leading, spacing: 12) {
                    Text(target.format.direction == .pace ? "Target pace" : "Target speed")
                        .font(.headline)
                        .accessibilityAddTraits(.isHeader)
                    RateEditor(target: target) { amount in
                        var updated = settings
                        updated.rateSelection.select(amount: amount, in: target.format)
                        if updated != settings {
                            settings = updated
                        }
                    }
                }
                .padding(16)
                .background(.white, in: RoundedRectangle(cornerRadius: 20))
                startRunButton
                LocationPermissionNotice(access: tracker.access)
            }
            .padding(20)
        }
        .background(pageBackground.ignoresSafeArea())
    }

    private var startRunButton: some View {
        Button {
            settings.save()
            tracker.start(target: settings.rateSelection.target)
        } label: {
            Label("Start Run", systemImage: "play.fill")
                .font(.headline).frame(maxWidth: .infinity).padding(18)
        }
        .buttonStyle(.borderedProminent).tint(actionColor)
        .disabled(!tracker.canStart)
    }

    private func summaryView(_ summary: RunSummary) -> some View {
        ScrollView {
            VStack(spacing: 24) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 64))
                    .foregroundStyle(.green)
                    .accessibilityHidden(true)
                Text("Run complete")
                    .font(.largeTitle.bold())
                    .multilineTextAlignment(.center)
                    .accessibilityAddTraits(.isHeader)
                summaryStats(summary)
                Button {
                    tracker.clearSummary()
                } label: {
                    Text("Done").font(.headline).frame(maxWidth: .infinity).padding(16)
                }
                .buttonStyle(.borderedProminent).tint(actionColor)
            }
            .padding(24)
        }
        .background(pageBackground.ignoresSafeArea())
    }

    private func summaryStats(_ summary: RunSummary) -> some View {
        let isPace = settings.rateSelection.target.format.direction == .pace
        return VStack(spacing: 0) {
            summaryRow(
                "Distance",
                settings.distanceUnit.text(forMeters: summary.distanceMeters, locale: locale),
                id: "summaryDistance"
            )
            Divider()
            summaryRow("Elapsed time", elapsedTimeText(summary.elapsedSeconds), id: "summaryElapsed")
            Divider()
            summaryRow(
                isPace ? "Average pace" : "Average speed",
                rateText(summary.averagePaceSecondsPerMile),
                id: "summaryAverage"
            )
            Divider()
            summaryRow(
                isPace ? "Target pace" : "Target speed",
                rateText(summary.target.secondsPerMile),
                id: "summaryTarget"
            )
        }
        .padding(.horizontal, 18)
        .background(.white, in: RoundedRectangle(cornerRadius: 18))
    }

    private func summaryRow(_ title: String, _ value: String, id: String) -> some View {
        let label = Text(title).foregroundStyle(.secondary)
        let reading = Text(value).fontWeight(.semibold).accessibilityIdentifier(id)
        return ViewThatFits(in: .horizontal) {
            HStack {
                label
                Spacer(minLength: 16)
                reading
            }
            VStack(alignment: .leading, spacing: 4) {
                label
                reading
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, 16)
    }

    private func rateText(_ reference: Double?) -> String {
        settings.rateSelection.target.format.displayText(forSecondsPerMile: reference, locale: locale) ?? "—"
    }
}

private struct ActiveRunView: View {
    @ObservedObject var tracker: RunTracker
    let settings: AppSettings

    @Environment(\.locale) private var locale
    @ScaledMetric(relativeTo: .largeTitle) private var gapSize = 112.0

    var backgroundColor: Color {
        guard let gap = liveGap else {
            return Color(white: 0.20)
        }
        return gap < 0 ? Color(red: 0.68, green: 0.16, blue: 0.18) : Color(red: 0.10, green: 0.43, blue: 0.24)
    }

    private var liveGap: Int? {
        tracker.displayedGapFeet.flatMap { settings.gapUnit.roundedGap(fromFeet: $0) }
    }

    var body: some View {
        VStack(spacing: 0) {
            ViewThatFits(in: .vertical) {
                activeRunContent
                ScrollView { activeRunContent }
            }
            .frame(maxHeight: .infinity)

            Button(role: .destructive, action: tracker.end) {
                Label("End Run", systemImage: "stop.fill").font(.headline).frame(maxWidth: .infinity).padding(16)
            }
            .buttonStyle(.borderedProminent)
            .tint(.white.opacity(0.18))
            .padding(.horizontal, 24)
            .padding(.top, 8)
            .padding(.bottom, 20)
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background {
            backgroundColor.ignoresSafeArea().animation(.easeInOut(duration: 0.35), value: backgroundColor)
        }
    }

    private var activeRunContent: some View {
        VStack(spacing: 20) {
            Text(elapsedTimeText(tracker.elapsedSeconds))
                .font(.title3.monospacedDigit().bold())
                .accessibilityLabel("Elapsed time")
                .accessibilityValue(elapsedTimeText(tracker.elapsedSeconds))
                .accessibilityIdentifier("liveElapsed")
                .frame(maxWidth: .infinity, alignment: .trailing)
            Spacer(minLength: 0)
            gapDisplay
            Spacer(minLength: 0)
            runMetrics
        }
        .padding(.horizontal, 24)
        .padding(.top, 20)
        .padding(.bottom, 12)
    }

    @ViewBuilder
    private var gapDisplay: some View {
        if let liveGap {
            VStack(spacing: 4) {
                Text(gapDirection(liveGap)).font(.headline).tracking(4)
                let gapText = gapText(liveGap)
                Text(gapText)
                    .font(.system(size: min(gapSize, 140), weight: .bold, design: .rounded).monospacedDigit())
                    .minimumScaleFactor(0.35)
                    .lineLimit(1)
                    .accessibilityLabel("Pace gap")
                    .accessibilityValue(gapText)
                Text(settings.gapUnit.rawValue.uppercased()).font(.headline).tracking(4)
                    .accessibilityIdentifier("liveGapUnit")
            }
            .multilineTextAlignment(.center)
        } else if tracker.access == .precise {
            Text("Waiting for pace")
                .font(.title.bold())
                .multilineTextAlignment(.center)
        } else {
            VStack(spacing: 8) {
                Text("Pace unavailable").font(.title.bold())
                LocationPermissionNotice(access: tracker.access)
            }
            .multilineTextAlignment(.center)
        }
    }

    private var runMetrics: some View {
        ViewThatFits(in: .horizontal) {
            HStack {
                liveDistance
                Spacer(minLength: 16)
                liveTarget
            }
            VStack(alignment: .leading, spacing: 6) {
                liveDistance
                liveTarget
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .font(.subheadline.weight(.semibold))
    }

    private func gapDirection(_ gap: Int) -> String {
        if gap == 0 {
            return "ON TARGET"
        }
        return gap > 0 ? "AHEAD" : "BEHIND"
    }

    private func gapText(_ gap: Int) -> String {
        let number = gap.formatted(.number.grouping(.never).locale(locale))
        return gap > 0 ? "+\(number)" : number
    }

    private var liveDistance: some View {
        Label(settings.distanceUnit.text(forMeters: tracker.distanceMeters, locale: locale), systemImage: "figure.run")
            .accessibilityIdentifier("liveDistance")
    }

    @ViewBuilder
    private var liveTarget: some View {
        if let target = tracker.target {
            let format = settings.rateSelection.target.format
            let rate = format.displayText(forSecondsPerMile: target.secondsPerMile, locale: locale) ?? "—"
            Text("Target \(rate)")
                .accessibilityIdentifier("liveTarget")
        }
    }
}

private func elapsedTimeText(_ seconds: TimeInterval) -> String {
    let total = max(0, Int(seconds))
    return String(format: "%lld:%02lld:%02lld", Int64(total / 3_600), Int64((total / 60) % 60), Int64(total % 60))
}
