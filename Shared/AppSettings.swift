import Foundation

enum RunDistanceUnit: String, CaseIterable, Codable {
    case miles, kilometers

    private var unit: RateDistance {
        self == .miles ? .miles : .kilometers
    }

    func text(forMeters meters: Double, locale: Locale) -> String {
        let distance = (meters / unit.meters).formatted(.number.precision(.fractionLength(2)).locale(locale))
        return "\(distance) \(unit.abbreviation)"
    }
}

enum PaceGapUnit: String, CaseIterable, Codable {
    case feet, meters

    func roundedGap(fromFeet feet: Double) -> Int? {
        let gap = self == .feet ? feet : feet / PaceMath.feetPerMeter
        return Int(exactly: gap.rounded())
    }
}

struct AppSettings: Codable, Equatable {
    var rateSelection: RateSelection
    var distanceUnit: RunDistanceUnit
    var gapUnit: PaceGapUnit

    private static let storageKey = "appSettings"

    static func load(from defaults: UserDefaults = .standard, locale: Locale = .current) -> Self {
        if let data = defaults.data(forKey: storageKey),
           let saved = try? JSONDecoder().decode(Self.self, from: data)
        {
            return saved
        }

        let savedRate = RateSelection.saved(from: defaults)
        let useMetric = savedRate == nil && locale.measurementSystem == .metric
        return Self(
            rateSelection: savedRate ?? RateSelection.initial(locale: locale),
            distanceUnit: useMetric ? .kilometers : .miles,
            gapUnit: useMetric ? .meters : .feet
        )
    }

    func save(to defaults: UserDefaults = .standard) {
        if let data = try? JSONEncoder().encode(self) {
            defaults.set(data, forKey: Self.storageKey)
        }
    }
}
