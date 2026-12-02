import SwiftUI

@main
struct PacerrApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct ContentView: View {
    @StateObject private var tracker = RunTracker()
    @AppStorage("targetPaceSecondsPerMile") private var savedTargetPace = 600.0
    @State private var paceMinutes = "10"
    @State private var paceSeconds = "00"
    private enum PaceField: String { case minutes, seconds }
    @FocusState private var focusedField: PaceField?
    @Environment(\.openURL) private var openURL

    private var selectedPaceSeconds: Double? {
        PaceMath.parseTarget(minutes: paceMinutes, seconds: paceSeconds)
    }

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
        .onAppear {
            let pace = max(1, Int(savedTargetPace))
            paceMinutes = String(pace / 60)
            paceSeconds = String(format: "%02d", pace % 60)
        }
        .preferredColorScheme(.light)
    }

    private var setupView: some View {
        NavigationStack {
            VStack(spacing: 26) {
                VStack(spacing: 8) {
                    Image(systemName: "figure.run").font(.system(size: 56, weight: .medium)).foregroundStyle(.green)
                    Text("Run Pace").font(.largeTitle.bold())
                    Text("Choose your goal. We’ll show how far ahead or behind you are.")
                        .multilineTextAlignment(.center).foregroundStyle(.secondary)
                }
                VStack(alignment: .leading, spacing: 12) {
                    Text("TARGET PACE").font(.caption.bold()).foregroundStyle(.secondary)
                    HStack(spacing: 8) {
                        paceField(.minutes, text: $paceMinutes)
                        Text(":").font(.title.bold())
                        paceField(.seconds, text: $paceSeconds)
                        Text("per mile").foregroundStyle(.secondary)
                    }
                }.padding(20).background(.white, in: RoundedRectangle(cornerRadius: 20))
                if let message = tracker.locationMessage {
                    Text(message).font(.callout).multilineTextAlignment(.center).foregroundStyle(.orange)
                }
                Button {
                    guard let pace = selectedPaceSeconds else { return }
                    savedTargetPace = pace
                    focusedField = nil
                    tracker.start(targetPaceSecondsPerMile: pace)
                } label: {
                    Label("Start Run", systemImage: "play.fill")
                        .font(.headline).frame(maxWidth: .infinity).padding(18)
                }
                .buttonStyle(.borderedProminent).tint(.green).disabled(selectedPaceSeconds == nil)
                Text("Pacerr uses precise location during your run, including while the screen is locked. Location is processed on this iPhone and tracking stops when you end the run.")
                    .font(.footnote).multilineTextAlignment(.center).foregroundStyle(.secondary)
                if tracker.authorization == .denied || tracker.authorization == .restricted {
                    Button("Open Settings", action: openLocationSettings)
                }
                Spacer(minLength: 0)
            }
            .padding(24)
            .background(Color(red: 0.95, green: 0.96, blue: 0.93).ignoresSafeArea())
            .navigationTitle("Pacerr").navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button("Done") { focusedField = nil }
                }
            }
        }
    }

    private func paceField(_ field: PaceField, text: Binding<String>) -> some View {
        TextField(field == .minutes ? "min" : "sec", text: text)
            .accessibilityLabel(field == .minutes ? "Pace minutes" : "Pace seconds")
            .focused($focusedField, equals: field)
            .keyboardType(.numberPad).multilineTextAlignment(.center).font(.title2.monospacedDigit().bold())
            .frame(width: 66).padding(10).background(Color(.systemGray6), in: RoundedRectangle(cornerRadius: 10))
            .onChange(of: text.wrappedValue) { _, newValue in
                text.wrappedValue = String(newValue.filter(\.isNumber).prefix(2))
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
                Label(String(format: "%.2f mi", tracker.distanceMeters / PaceMath.metersPerMile), systemImage: "figure.run")
                Spacer()
                Text("Target \(paceString(tracker.targetPaceSecondsPerMile))/mi")
            }.font(.subheadline.weight(.semibold)).padding(.horizontal, 24).padding(.bottom, 20)
            Button(role: .destructive, action: tracker.end) {
                Label("End Run", systemImage: "stop.fill").font(.headline).frame(maxWidth: .infinity).padding(16)
            }.buttonStyle(.borderedProminent).tint(.white.opacity(0.18)).padding(.horizontal, 24).padding(.bottom, 30)
        }
        .foregroundStyle(.white).frame(maxWidth: .infinity, maxHeight: .infinity)
        .background((tracker.hasReliableLocation ? color : Color(white: 0.20)).ignoresSafeArea()).animation(.easeInOut(duration: 0.35), value: ahead)
    }

    private func summaryView(_ summary: RunSummary) -> some View {
        NavigationStack {
            VStack(spacing: 24) {
                Image(systemName: "checkmark.circle.fill").font(.system(size: 64)).foregroundStyle(.green)
                Text("Run complete").font(.largeTitle.bold())
                VStack(spacing: 0) {
                    summaryRow("Distance", String(format: "%.2f mi", summary.distanceMeters / PaceMath.metersPerMile))
                    Divider()
                    summaryRow("Elapsed time", timeString(summary.elapsedSeconds))
                    Divider()
                    summaryRow("Average pace", summary.averagePaceSecondsPerMile.map { "\(paceString($0))/mi" } ?? "—")
                    Divider()
                    summaryRow("Target pace", "\(paceString(summary.targetPaceSecondsPerMile))/mi")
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
        if let url = URL(string: UIApplication.openSettingsURLString) { openURL(url) }
    }

    private func summaryRow(_ title: String, _ value: String) -> some View {
        HStack { Text(title).foregroundStyle(.secondary); Spacer(); Text(value).fontWeight(.semibold) }
            .padding(.vertical, 16)
    }

    private func timeString(_ seconds: TimeInterval) -> String {
        let total = max(0, Int(seconds))
        return String(format: "%lld:%02lld:%02lld", Int64(total / 3600), Int64((total / 60) % 60), Int64(total % 60))
    }

    private func paceString(_ seconds: Double) -> String {
        let total = max(0, Int(seconds.rounded()))
        return String(format: "%lld:%02lld", Int64(total / 60), Int64(total % 60))
    }
}
