import SwiftUI

struct RateEditor: View {
    let target: RateTarget
    let onFormatChange: (RateFormat) -> Void
    let onAmountChange: (Int) -> Void

    @State private var showingFormat = false
    @Environment(\.locale) private var locale

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(target.format.text(for: target.amount, locale: locale))
                .font(.largeTitle.bold().monospacedDigit())
                .accessibilityIdentifier("targetRate")

            RateWheels(target: target, onAmountChange: onAmountChange)
                .id(target.format)

            Divider()
            formatButton
        }
        .sheet(isPresented: $showingFormat) {
            RateFormatSheet(format: target.format, onApply: onFormatChange)
        }
    }

    private var formatButton: some View {
        Button {
            showingFormat = true
        } label: {
            HStack(spacing: 8) {
                ViewThatFits(in: .horizontal) {
                    HStack {
                        Text("Format").foregroundStyle(.secondary)
                        Spacer()
                        Text(target.format.unitName)
                            .fixedSize()
                    }
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Format").foregroundStyle(.secondary)
                        Text(target.format.unitName)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                Image(systemName: "chevron.right")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.secondary)
            }
            .font(.subheadline.weight(.medium))
            .multilineTextAlignment(.leading)
            .frame(minHeight: 44)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Target format")
        .accessibilityValue(target.format.unitName)
    }
}

private struct RateFormatSheet: View {
    @State private var format: RateFormat
    let onApply: (RateFormat) -> Void

    @Environment(\.dismiss) private var dismiss

    init(format: RateFormat, onApply: @escaping (RateFormat) -> Void) {
        _format = State(initialValue: format)
        self.onApply = onApply
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Picker("Measure", selection: adjustingFormat(\.direction)) {
                        Text("Pace").tag(RateDirection.pace)
                        Text("Speed").tag(RateDirection.speed)
                    }
                    .pickerStyle(.segmented)
                }
                Section {
                    if format.direction == .pace {
                        timeUnit
                        distanceUnit
                    } else {
                        distanceUnit
                        timeUnit
                    }
                } header: {
                    Text(format.unitName)
                        .textCase(nil)
                }
            }
            .navigationTitle("Target format")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { actions }
        }
    }

    @ToolbarContentBuilder
    private var actions: some ToolbarContent {
        ToolbarItem(placement: .cancellationAction) {
            Button("Cancel") { dismiss() }
                .keyboardShortcut(.cancelAction)
        }
        ToolbarItem(placement: .confirmationAction) {
            Button("Done") {
                onApply(format)
                dismiss()
            }
            .keyboardShortcut(.defaultAction)
        }
    }

    private var timeUnit: some View {
        let times = format.supportedTimes
        return Group {
            if times.count == 1 {
                LabeledContent("Time unit", value: format.time.rawValue.capitalized)
            } else {
                Picker("Time unit", selection: $format.time) {
                    ForEach(times, id: \.self) { time in
                        Text(time.rawValue.capitalized).tag(time)
                    }
                }
            }
        }
    }

    private var distanceUnit: some View {
        Picker("Distance unit", selection: adjustingFormat(\.distance)) {
            ForEach(RateDistance.allCases, id: \.self) { distance in
                Text(distance.rawValue.capitalized).tag(distance)
            }
        }
    }

    private func adjustingFormat<Value>(_ key: WritableKeyPath<RateFormat, Value>) -> Binding<Value> {
        Binding {
            format[keyPath: key]
        } set: { value in
            var updated = format
            updated[keyPath: key] = value
            format = updated.supportedFormat
        }
    }
}

private extension RateFormat {
    var unitName: String {
        if direction == .pace {
            let singularDistance = distance == .feet ? "foot" : String(distance.rawValue.dropLast())
            return "\(time.rawValue.capitalized) per \(singularDistance)"
        }
        return "\(distance.rawValue.capitalized) per \(time.rawValue.dropLast())"
    }
}

private struct RateWheels: View {
    let target: RateTarget
    let onAmountChange: (Int) -> Void

    @Environment(\.locale) private var locale
    @ScaledMetric(relativeTo: .body)
    private var wheelHeight = 107.0

    var body: some View {
        let layout = RateWheelLayout(target: target)
        HStack(spacing: 4) {
            ForEach(layout.components.indices, id: \.self) { index in
                wheel(layout, at: index)
            }
        }
    }

    private func wheel(_ layout: RateWheelLayout, at index: Int) -> some View {
        let component = layout.components[index]
        let label = target.format.direction == .speed ? target.format.unitName : component.name
        let choices = layout.choices(at: index, amount: target.amount)
        let whole = IntegerFormatStyle<Int>(locale: locale)
        let style = component.isRemainder ? whole.grouping(.never).precision(.integerLength(2)) : whole
        let selected = Binding {
            layout.value(at: index, amount: target.amount)
        } set: { newValue in
            onAmountChange(layout.amount(afterSelecting: newValue, at: index, current: target.amount))
        }

        return VStack(spacing: 0) {
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
                .accessibilityHidden(true)
            Group {
                if choices.count > 1_000 {
                    LargeNumberWheel(choices: choices, style: style, selection: selected)
                } else {
                    Picker(label, selection: selected) {
                        ForEach(choices, id: \.self) { value in
                            Text(value.formatted(style)).tag(value)
                        }
                    }
                    .pickerStyle(.wheel)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: wheelHeight)
            .clipped()
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(label)
        .accessibilityValue(selected.wrappedValue.formatted(style))
        .accessibilityIdentifier("rateWheel.\(component.name.lowercased())")
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment:
                selected.wrappedValue += 1
            case .decrement:
                selected.wrappedValue -= 1
            @unknown default:
                break
            }
        }
    }
}

/// UIPickerView requests labels as needed, even when a unit has thousands of whole values.
private struct LargeNumberWheel: UIViewRepresentable {
    let choices: ClosedRange<Int>
    let style: IntegerFormatStyle<Int>
    @Binding var selection: Int

    func makeCoordinator() -> Coordinator {
        Coordinator(wheel: self)
    }

    func makeUIView(context: Context) -> UIPickerView {
        let picker = UIPickerView()
        picker.dataSource = context.coordinator
        picker.delegate = context.coordinator
        picker.selectRow(selection - choices.lowerBound, inComponent: 0, animated: false)
        return picker
    }

    func updateUIView(_ picker: UIPickerView, context: Context) {
        let previous = context.coordinator.wheel
        context.coordinator.wheel = self
        if previous.choices != choices || previous.style != style {
            picker.reloadAllComponents()
        }
        let row = selection - choices.lowerBound
        if picker.selectedRow(inComponent: 0) != row {
            picker.selectRow(row, inComponent: 0, animated: false)
        }
    }

    final class Coordinator: NSObject, UIPickerViewDataSource, UIPickerViewDelegate {
        var wheel: LargeNumberWheel

        init(wheel: LargeNumberWheel) {
            self.wheel = wheel
        }

        func numberOfComponents(in _: UIPickerView) -> Int {
            1
        }

        func pickerView(_: UIPickerView, numberOfRowsInComponent _: Int) -> Int {
            wheel.choices.count
        }

        func pickerView(_: UIPickerView, titleForRow row: Int, forComponent _: Int) -> String? {
            (wheel.choices.lowerBound + row).formatted(wheel.style)
        }

        func pickerView(_: UIPickerView, didSelectRow row: Int, inComponent _: Int) {
            wheel.selection = wheel.choices.lowerBound + row
        }
    }
}
