//
//  DebugEnv.swift
//  AyMusic
//
//  Created by Shiyukine on 12/27/26.
//

#if DEBUG
import Foundation

/// Custom environment variables for development, like a Node.js .env file.
/// They come from AyMusic/debug.env, which is not tracked by git and is optional.
enum DebugEnv {
    /// Variables of the process win over the ones of the file, like dotenv
    static var all: [String: String] {
        let url = Bundle.main.url(forResource: "debug", withExtension: "env")
        let text = url.flatMap { try? String(contentsOf: $0, encoding: .utf8) } ?? ""
        return parse(text).merging(ProcessInfo.processInfo.environment) { _, process in process }
    }

    /// One KEY=VALUE per line. Empty lines and lines starting with # are ignored, quotes around the value are removed.
    static func parse(_ text: String) -> [String: String] {
        var env: [String: String] = [:]
        for line in text.split(whereSeparator: \.isNewline) {
            let line = line.trimmingCharacters(in: .whitespaces)
            guard !line.hasPrefix("#"), let equal = line.firstIndex(of: "=") else { continue }
            let key = line[..<equal].trimmingCharacters(in: .whitespaces)
            var value = line[line.index(after: equal)...].trimmingCharacters(in: .whitespaces)
            if value.count >= 2, let quote = value.first, quote == "\"" || quote == "'", value.last == quote {
                value = String(value.dropFirst().dropLast())
            }
            if !key.isEmpty { env[key] = value }
        }
        return env
    }
}
#endif
