import SwiftUI

struct SettingsView: View {
    @Binding var settings: AppSettings
    @Environment(\.dismiss) private var dismiss

    private var format: RateFormat {
        settings.rateSelection.target.format
    }

    var body: some View {
        NavigationStack {
            Form {
                rateSection
                displaySection
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Close", systemImage: "xmark") { dismiss() }
                        .labelStyle(.iconOnly)
                        .accessibilityIdentifier("settings.close")
                        .keyboardShortcut(.cancelAction)
                }
            }
        }
    }

    private var rateSection: some View {
        Section("Rate") {
            Picker("Format", selection: formatChoice(\.direction)) {
                Text("Pace").tag(RateDirection.pace)
                Text("Speed").tag(RateDirection.speed)
            }
            .accessibilityIdentifier("settings.rateDirection")

            Picker("Distance unit", selection: formatChoice(\.distance)) {
                ForEach(RateDistance.allCases, id: \.self) { unit in
                    Text(unit.rawValue.capitalized).tag(unit)
                }
            }
            .accessibilityIdentifier("settings.rateDistance")

            if format.supportedTimes.count == 1 {
                LabeledContent("Time unit", value: format.time.rawValue.capitalized)
            } else {
                Picker("Time unit", selection: formatChoice(\.time)) {
                    ForEach(format.supportedTimes, id: \.self) { unit in
                        Text(unit.rawValue.capitalized).tag(unit)
                    }
                }
                .accessibilityIdentifier("settings.rateTime")
            }
        }
    }

    private var displaySection: some View {
        Section("Run display") {
            Picker("Total distance", selection: $settings.distanceUnit) {
                ForEach(RunDistanceUnit.allCases, id: \.self) { unit in
                    Text(unit.rawValue.capitalized).tag(unit)
                }
            }
            .accessibilityIdentifier("settings.totalDistance")

            Picker("Pace gap", selection: $settings.gapUnit) {
                ForEach(PaceGapUnit.allCases, id: \.self) { unit in
                    Text(unit.rawValue.capitalized).tag(unit)
                }
            }
            .accessibilityIdentifier("settings.paceGap")
        }
    }

    private func formatChoice<Value>(_ key: WritableKeyPath<RateFormat, Value>) -> Binding<Value> {
        Binding {
            format[keyPath: key]
        } set: { value in
            var updated = format
            updated[keyPath: key] = value
            settings.rateSelection.select(format: updated.supportedFormat)
        }
    }
}
