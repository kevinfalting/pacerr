#if DEBUG
    import Foundation
    import OSLog

    @MainActor
    enum RunDiagnostics {
        private static let log = Logger(subsystem: Bundle.main.bundleIdentifier ?? "Pacerr", category: "RunLocation")
        private static let fileLimit = 256 * 1_024
        private static let formatter: ISO8601DateFormatter = {
            let timestampFormatter = ISO8601DateFormatter()
            timestampFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
            return timestampFormatter
        }()

        private static var file: FileHandle?
        private static var size = 0

        static func record(_ event: String) {
            log.debug("\(event, privacy: .public)")
            let line = Data("\(formatter.string(from: Date()))\t\(event)\n".utf8)
            do {
                if file == nil {
                    try openLog()
                }
                if size + line.count > fileLimit {
                    try rotateLog()
                }
                try file?.write(contentsOf: line)
                size += line.count
            } catch {
                try? file?.close()
                file = nil
                log.error("Unable to write the on-device diagnostic log")
            }
        }

        private static func directory() throws -> URL {
            let manager = FileManager.default
            let documents = try manager.url(
                for: .documentDirectory,
                in: .userDomainMask,
                appropriateFor: nil,
                create: true
            )
            var directory = documents.appending(path: "PacerrDiagnostics", directoryHint: .isDirectory)
            if !manager.fileExists(atPath: directory.path) {
                try manager.createDirectory(at: directory, withIntermediateDirectories: false)
            }
            var values = URLResourceValues()
            values.isExcludedFromBackup = true
            try directory.setResourceValues(values)
            return directory
        }

        private static func openLog() throws {
            let url = try directory().appending(path: "RunLocation.log")
            if !FileManager.default.fileExists(atPath: url.path) {
                try Data().write(to: url, options: .completeFileProtectionUntilFirstUserAuthentication)
            }
            let handle = try FileHandle(forWritingTo: url)
            size = try Int(handle.seekToEnd())
            file = handle
        }

        private static func rotateLog() throws {
            try file?.close()
            file = nil
            let folder = try directory()
            let current = folder.appending(path: "RunLocation.log")
            let previous = folder.appending(path: "RunLocation.previous.log")
            let manager = FileManager.default
            if manager.fileExists(atPath: previous.path) {
                try manager.removeItem(at: previous)
            }
            try manager.moveItem(at: current, to: previous)
            try openLog()
        }
    }
#endif
