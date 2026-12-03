import SwiftUI

@main
struct PacerrApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct ContentView: View {
    @StateObject private var tracker = RunTracker()
    @State private var rateSelection = RateSelection.load()
    @Environment(\.openURL) private var openURL
    @Environment(\.locale) private var locale

    var body: some View {
        Group {
            if let summary = tracker.completedSummary {
                summaryView(summary)
            } else if tracker.isRunning {
                activeRunView
            } else {
                setupView
            }
        }
        .onChange(of: rateSelection) { _, selection in selection.save() }
        .preferredColorScheme(.light)
    }

    private var setupView: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    VStack(alignment: .leading, spacing: 12) {
                        Text(rateSelection.target.format.direction == .pace ? "Target pace" : "Target speed")
                            .font(.headline)
                            .accessibilityAddTraits(.isHeader)
                        rateEditor
                    }
                    .padding(16)
                    .background(.white, in: RoundedRectangle(cornerRadius: 20))
                    if let message = tracker.locationMessage {
                        Text(message).font(.callout).multilineTextAlignment(.center).foregroundStyle(.orange)
                    }
                    startRunButton
                    Text(
                        """
                        Pacerr uses precise location during your run, including while the screen is locked. \
                        Location is processed on this iPhone and tracking stops when you end the run.
                        """
                    )
                    .font(.footnote).multilineTextAlignment(.center).foregroundStyle(.secondary)
                    if tracker.authorization == .denied || tracker.authorization == .restricted {
                        Button("Open Settings", action: openLocationSettings)
                    }
                }
                .padding(20)
            }
            .background(Color(red: 0.95, green: 0.96, blue: 0.93).ignoresSafeArea())
            .navigationTitle("Pacerr").navigationBarTitleDisplayMode(.inline)
        }
    }

    private var startRunButton: some View {
        Button {
            rateSelection.save()
            tracker.start(target: rateSelection.target)
        } label: {
            Label("Start Run", systemImage: "play.fill")
                .font(.headline).frame(maxWidth: .infinity).padding(18)
        }
        .buttonStyle(.borderedProminent).tint(.green)
    }

    private var rateEditor: some View {
        let current = rateSelection.target.format
        return RateEditor(target: rateSelection.target) { format in
            rateSelection.select(format: format)
        } onAmountChange: { amount in
            rateSelection.select(amount: amount, in: current)
        }
    }

    private var activeRunView: some View {
        let gap = Int(tracker.displayedGapFeet.rounded())
        let ahead = gap >= 0
        let direction = gap == 0 ? "ON TARGET" : (ahead ? "AHEAD" : "BEHIND")
        let color = ahead ? Color(red: 0.10, green: 0.48, blue: 0.28) : Color(red: 0.68, green: 0.16, blue: 0.18)
        return VStack(spacing: 0) {
            HStack {
                Label("RUN IN PROGRESS", systemImage: "location.fill").font(.caption.bold()).tracking(1)
                Spacer()
                Text(timeString(tracker.elapsedSeconds)).font(.title3.monospacedDigit().bold())
            }.padding(.horizontal, 24).padding(.top, 22)
            Spacer()
            Text(tracker.hasReliableLocation ? direction : "GPS SIGNAL")
                .font(.headline).tracking(4).padding(.bottom, 8)
            Text(tracker.hasReliableLocation ? String(format: "%+lld", Int64(gap)) : "—")
                .font(.system(size: 112, weight: .bold, design: .rounded).monospacedDigit())
                .minimumScaleFactor(0.55).lineLimit(1)
            Text(tracker.hasReliableLocation ? "FEET" : "WAITING")
                .font(.headline).tracking(4).padding(.top, 2)
            if let message = tracker.locationMessage {
                Text(message).font(.callout).multilineTextAlignment(.center).padding(.horizontal, 30).padding(.top, 22)
            }
            Spacer()
            HStack {
                Label(
                    String(format: "%.2f mi", tracker.distanceMeters / PaceMath.metersPerMile),
                    systemImage: "figure.run"
                )
                Spacer()
                if let target = tracker.target {
                    Text("Target \(rateText(target))")
                }
            }.font(.subheadline.weight(.semibold)).padding(.horizontal, 24).padding(.bottom, 20)
            Button(role: .destructive, action: tracker.end) {
                Label("End Run", systemImage: "stop.fill").font(.headline).frame(maxWidth: .infinity).padding(16)
            }.buttonStyle(.borderedProminent).tint(.white.opacity(0.18)).padding(.horizontal, 24).padding(.bottom, 30)
        }
        .foregroundStyle(.white).frame(maxWidth: .infinity, maxHeight: .infinity)
        .background((tracker.hasReliableLocation ? color : Color(white: 0.20)).ignoresSafeArea()).animation(
            .easeInOut(duration: 0.35),
            value: ahead
        )
    }

    private func summaryView(_ summary: RunSummary) -> some View {
        let format = summary.target.format
        let average = summary.averagePaceSecondsPerMile.flatMap { RateTarget(format: format, reference: $0) }
        return NavigationStack {
            VStack(spacing: 24) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 64))
                    .foregroundStyle(.green)
                    .accessibilityHidden(true)
                Text("Run complete").font(.largeTitle.bold())
                VStack(spacing: 0) {
                    summaryRow("Distance", String(format: "%.2f mi", summary.distanceMeters / PaceMath.metersPerMile))
                    Divider()
                    summaryRow("Elapsed time", timeString(summary.elapsedSeconds))
                    Divider()
                    summaryRow(
                        format.direction == .pace ? "Average pace" : "Average speed",
                        average.map(rateText) ?? "—"
                    )
                    Divider()
                    summaryRow(format.direction == .pace ? "Target pace" : "Target speed", rateText(summary.target))
                }.padding(.horizontal, 18).background(.white, in: RoundedRectangle(cornerRadius: 18))
                Button {
                    tracker.clearSummary()
                } label: {
                    Text("Done").font(.headline).frame(maxWidth: .infinity).padding(16)
                }.buttonStyle(.borderedProminent).tint(.green)
                Spacer()
            }.padding(24).background(Color(red: 0.95, green: 0.96, blue: 0.93).ignoresSafeArea())
                .navigationTitle("Run Summary").navigationBarTitleDisplayMode(.inline)
        }
    }

    private func openLocationSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString) {
            openURL(url)
        }
    }

    private func summaryRow(_ title: String, _ value: String) -> some View {
        HStack {
            Text(title).foregroundStyle(.secondary)
            Spacer()
            Text(value).fontWeight(.semibold)
        }
        .padding(.vertical, 16)
    }

    private func timeString(_ seconds: TimeInterval) -> String {
        let total = max(0, Int(seconds))
        return String(format: "%lld:%02lld:%02lld", Int64(total / 3_600), Int64((total / 60) % 60), Int64(total % 60))
    }

    private func rateText(_ target: RateTarget) -> String {
        target.format.text(for: target.amount, locale: locale)
    }
}
