import Foundation

enum RateDirection: String, CaseIterable, Codable {
    case pace
    case speed
}

enum RateDistance: String, CaseIterable, Codable {
    case feet, meters, yards, miles, kilometers

    var meters: Double {
        switch self {
        case .feet:
            0.3048
        case .meters:
            1
        case .yards:
            0.9144
        case .miles:
            PaceMath.metersPerMile
        case .kilometers:
            1_000
        }
    }

    var abbreviation: String {
        switch self {
        case .feet:
            "ft"
        case .meters:
            "m"
        case .yards:
            "yd"
        case .miles:
            "mi"
        case .kilometers:
            "km"
        }
    }
}

enum RateTime: String, CaseIterable, Codable {
    case seconds, minutes, hours

    var seconds: Int {
        switch self {
        case .seconds:
            1
        case .minutes:
            60
        case .hours:
            3_600
        }
    }

    var abbreviation: String {
        switch self {
        case .seconds:
            "s"
        case .minutes:
            "min"
        case .hours:
            "h"
        }
    }
}

struct RateFormat: Codable, Equatable, Hashable {
    var direction: RateDirection
    var distance: RateDistance
    var time: RateTime

    static let minutesPerMile = Self(direction: .pace, distance: .miles, time: .minutes)

    static func preferred(hasLegacyTarget: Bool, locale: Locale) -> Self {
        if hasLegacyTarget || locale.measurementSystem == .us || locale.measurementSystem == .uk {
            return .minutesPerMile
        }
        return Self(direction: .pace, distance: .kilometers, time: .minutes)
    }

    /// Pace amounts count whole seconds. Speed amounts count whole distance units per selected time.
    func amount(forSecondsPerMile reference: Double) -> Int? {
        guard reference.isFinite, reference > 0 else {
            return nil
        }
        let value = units(forSecondsPerMile: reference)
        guard value.isFinite, value > 0, let rounded = Int(exactly: value.rounded(.toNearestOrAwayFromZero)) else {
            return nil
        }
        return max(1, rounded)
    }

    private func units(forSecondsPerMile reference: Double) -> Double {
        let secondsPerDistance = reference * (distance.meters / PaceMath.metersPerMile)
        return direction == .pace ? secondsPerDistance : Double(time.seconds) / secondsPerDistance
    }

    /// 30 mph through 0.5 mph, expressed as seconds per mile.
    static let pacingRange = 120.0 ... 7_200.0

    var selectableAmounts: ClosedRange<Int>? {
        let fast = units(forSecondsPerMile: Self.pacingRange.lowerBound)
        let slow = units(forSecondsPerMile: Self.pacingRange.upperBound)
        let lower = max(1, Int(min(fast, slow).rounded(.up)))
        let upper = Int(max(fast, slow).rounded(.down))
        return lower <= upper ? lower ... upper : nil
    }

    var supportedTimes: [RateTime] {
        RateTime.allCases.filter { time in
            Self(direction: direction, distance: distance, time: time).selectableAmounts != nil
        }
    }

    var supportedFormat: Self {
        guard selectableAmounts == nil else {
            return self
        }
        return Self(direction: direction, distance: distance, time: .hours)
    }

    func secondsPerMile(for amount: Int) -> Double? {
        guard amount > 0 else {
            return nil
        }
        let secondsPerDistance = direction == .pace ? Double(amount) : Double(time.seconds) / Double(amount)
        return secondsPerDistance * (PaceMath.metersPerMile / distance.meters)
    }

    func text(for amount: Int, locale: Locale) -> String {
        let whole = IntegerFormatStyle<Int>(locale: locale)
        let padded = whole.grouping(.never).precision(.integerLength(2))
        if direction == .speed {
            if distance == .miles, time == .hours {
                return "\(amount.formatted(whole)) mph"
            }
            return "\(amount.formatted(whole)) \(distance.abbreviation)/\(time.abbreviation)"
        }
        switch time {
        case .seconds:
            return "\(amount.formatted(whole)) s/\(distance.abbreviation)"
        case .minutes:
            return "\((amount / 60).formatted(whole)):\((amount % 60).formatted(padded))/\(distance.abbreviation)"
        case .hours:
            let hours = (amount / 3_600).formatted(whole)
            let minutes = (amount / 60 % 60).formatted(padded)
            let seconds = (amount % 60).formatted(padded)
            return "\(hours):\(minutes):\(seconds)/\(distance.abbreviation)"
        }
    }

    /// Live and recorded rates are independent of the next run's selectable wheel values.
    func displayText(forSecondsPerMile reference: Double?, locale: Locale) -> String? {
        guard let reference, reference.isFinite, reference > 0 else {
            return nil
        }
        let value = units(forSecondsPerMile: reference)
        guard value.isFinite, value > 0 else {
            return nil
        }

        let speedUnit = distance == .miles && time == .hours ? "mph" : "\(distance.abbreviation)/\(time.abbreviation)"
        let rounded = (value * 1_000).rounded() / 1_000
        guard rounded > 0, let whole = Int(exactly: rounded.rounded(.down)) else {
            let amount = direction == .pace ? value / Double(time.seconds) : value
            let text = amount.formatted(.number.notation(.scientific).precision(.significantDigits(3)).locale(locale))
            return "≈\(text) \(direction == .pace ? "\(time.abbreviation)/\(distance.abbreviation)" : speedUnit)"
        }

        let prefix = abs(value - rounded) > value.ulp * 8 ? "≈" : ""
        let decimal = FloatingPointFormatStyle<Double>(locale: locale).precision(.fractionLength(0 ... 3))
        if direction == .speed {
            return "\(prefix)\(rounded.formatted(decimal)) \(speedUnit)"
        }
        if time == .seconds {
            return "\(prefix)\(rounded.formatted(decimal)) s/\(distance.abbreviation)"
        }

        let integer = IntegerFormatStyle<Int>(locale: locale).grouping(.never)
        let seconds = Double(whole % 60) + (rounded - Double(whole))
        let padding = seconds < 10 ? 0.formatted(integer) : ""
        let secondsText = padding + seconds.formatted(decimal)
        if time == .minutes {
            return "\(prefix)\((whole / 60).formatted(integer)):\(secondsText)/\(distance.abbreviation)"
        }
        let hours = (whole / 3_600).formatted(integer)
        let minutes = (whole / 60 % 60).formatted(integer.precision(.integerLength(2)))
        return "\(prefix)\(hours):\(minutes):\(secondsText)/\(distance.abbreviation)"
    }
}

struct RateTarget: Codable, Equatable {
    let format: RateFormat
    let amount: Int

    var secondsPerMile: Double {
        guard let pace = format.secondsPerMile(for: amount) else {
            preconditionFailure("A rate target must have a positive amount.")
        }
        return pace
    }

    init?(format: RateFormat, amount: Int) {
        guard amount > 0 else {
            return nil
        }
        self.format = format
        self.amount = amount
    }

    init?(format: RateFormat, reference: Double) {
        guard let convertedAmount = format.amount(forSecondsPerMile: reference) else {
            return nil
        }
        self.init(format: format, amount: convertedAmount)
    }
}

struct RateSelection: Codable, Equatable {
    private(set) var target: RateTarget
    private(set) var referenceSecondsPerMile: Double

    private static let storageKey = "targetRateSelection"
    private static let legacyKey = "targetPaceSecondsPerMile"
    private static let defaultSecondsPerMile = 10.0 * 60

    mutating func select(format: RateFormat) {
        guard format != target.format,
              let converted = Self.convertedTarget(format: format, reference: referenceSecondsPerMile)
        else {
            return
        }
        target = converted
    }

    mutating func select(amount: Int, in format: RateFormat) {
        guard format == target.format, amount != target.amount,
              format.selectableAmounts?.contains(amount) == true,
              let edited = RateTarget(format: format, amount: amount)
        else {
            return
        }
        target = edited
        referenceSecondsPerMile = edited.secondsPerMile
    }

    static func saved(from defaults: UserDefaults) -> Self? {
        if let data = defaults.data(forKey: storageKey),
           let saved = try? JSONDecoder().decode(Self.self, from: data),
           saved.referenceSecondsPerMile.isFinite, saved.referenceSecondsPerMile > 0,
           let restoredTarget = convertedTarget(
               format: saved.target.format.supportedFormat,
               reference: saved.referenceSecondsPerMile
           )
        {
            return Self(
                target: restoredTarget,
                referenceSecondsPerMile: clampedReference(saved.referenceSecondsPerMile)
            )
        }

        guard let legacy = defaults.object(forKey: legacyKey) as? Double,
              RateFormat.minutesPerMile.amount(forSecondsPerMile: legacy) != nil,
              let legacyTarget = convertedTarget(format: .minutesPerMile, reference: legacy)
        else {
            return nil
        }
        return Self(target: legacyTarget, referenceSecondsPerMile: legacyTarget.secondsPerMile)
    }

    static func initial(locale: Locale) -> Self {
        let format = RateFormat.preferred(hasLegacyTarget: false, locale: locale)
        guard let defaultTarget = convertedTarget(format: format, reference: defaultSecondsPerMile) else {
            preconditionFailure("The default pace format must support the selected reference pace.")
        }
        return Self(target: defaultTarget, referenceSecondsPerMile: defaultSecondsPerMile)
    }

    private static func clampedReference(_ reference: Double) -> Double {
        min(max(reference, RateFormat.pacingRange.lowerBound), RateFormat.pacingRange.upperBound)
    }

    private static func convertedTarget(format: RateFormat, reference: Double) -> RateTarget? {
        guard let range = format.selectableAmounts,
              let amount = format.amount(forSecondsPerMile: clampedReference(reference))
        else {
            return nil
        }
        return RateTarget(format: format, amount: min(max(amount, range.lowerBound), range.upperBound))
    }
}

struct RateWheelLayout {
    struct Component {
        let name: String
        let place: Int
        let isRemainder: Bool
    }

    let range: ClosedRange<Int>
    let components: [Component]

    init(target: RateTarget) {
        let format = target.format
        range = format.selectableAmounts ?? target.amount ... target.amount

        if format.direction == .speed {
            components = [Component(name: "Speed", place: 1, isRemainder: false)]
            return
        }

        let times = RateTime.allCases.reversed().filter { $0.seconds <= format.time.seconds }
        components = times.map { time in
            Component(name: time.rawValue.capitalized, place: time.seconds, isRemainder: time != format.time)
        }
    }

    func value(at index: Int, amount: Int) -> Int {
        let wheel = components[index]
        let value = amount / wheel.place
        return wheel.isRemainder ? value % 60 : value
    }

    func choices(at index: Int, amount: Int) -> ClosedRange<Int> {
        let wheel = components[index]
        guard wheel.isRemainder else {
            return range.lowerBound / wheel.place ... range.upperBound / wheel.place
        }

        let higherPlace = wheel.place * 60
        let prefix = amount - amount % higherPlace
        let lower = max(0, (range.lowerBound - prefix) / wheel.place)
        let upper = min(59, (range.upperBound - prefix) / wheel.place)
        return lower ... upper
    }

    func amount(afterSelecting selection: Int, at index: Int, current: Int) -> Int {
        guard choices(at: index, amount: current).contains(selection) else {
            return current
        }
        let wheel = components[index]
        let withoutComponent = current - value(at: index, amount: current) * wheel.place
        let amount = withoutComponent + selection * wheel.place
        return min(max(amount, range.lowerBound), range.upperBound)
    }
}
