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
    @Environment(\.openURL) private var openURL
    @Environment(\.locale) private var locale

    private let pageBackground = Color(red: 0.95, green: 0.96, blue: 0.93)
    private let actionColor = Color(red: 0.10, green: 0.43, blue: 0.24)

    private var activeRun: ActiveRunView {
        ActiveRunView(tracker: tracker, settings: settings)
    }

    var body: some View {
        VStack(spacing: 0) {
            screenHeader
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
                if let message = tracker.locationMessage {
                    Text(message)
                        .font(.callout)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(Color(red: 0.53, green: 0.25, blue: 0.04))
                }
                startRunButton
                locationNotice
            }
            .padding(20)
        }
        .background(pageBackground.ignoresSafeArea())
    }

    @ViewBuilder
    private var locationNotice: some View {
        Text(
            """
            Pacerr uses precise location during your run, including while the screen is locked. \
            Location is processed on this iPhone and tracking stops when you end the run.
            """
        )
        .font(.footnote).multilineTextAlignment(.center).foregroundStyle(.secondary)
        if tracker.authorization == .denied || tracker.authorization == .restricted {
            Button("Open iPhone Settings", action: openLocationSettings)
                .frame(minHeight: 44)
        }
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

    private func openLocationSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString) {
            openURL(url)
        }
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
        tracker.hasReliableLocation ? settings.gapUnit.roundedGap(fromFeet: tracker.displayedGapFeet) : nil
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

    private var gapDisplay: some View {
        VStack(spacing: 4) {
            Text(gapDirection).font(.headline).tracking(4)
            Text(gapText)
                .font(.system(size: min(gapSize, 140), weight: .bold, design: .rounded).monospacedDigit())
                .minimumScaleFactor(0.35)
                .lineLimit(1)
                .accessibilityLabel("Pace gap")
                .accessibilityValue(gapText)
            Text(gapUnitLabel).font(.headline).tracking(4)
                .accessibilityIdentifier("liveGapUnit")
            if let message = tracker.locationMessage {
                Text(message).font(.callout).padding(.top, 12)
            }
        }
        .multilineTextAlignment(.center)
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

    private var gapDirection: String {
        guard let liveGap else {
            return "GPS SIGNAL"
        }
        if liveGap == 0 {
            return "ON TARGET"
        }
        return liveGap > 0 ? "AHEAD" : "BEHIND"
    }

    private var gapText: String {
        guard let liveGap else {
            return "—"
        }
        let number = liveGap.formatted(.number.grouping(.never).locale(locale))
        return liveGap > 0 ? "+\(number)" : number
    }

    private var gapUnitLabel: String {
        liveGap == nil ? "WAITING" : settings.gapUnit.rawValue.uppercased()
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
