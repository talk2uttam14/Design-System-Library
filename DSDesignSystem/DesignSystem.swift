import Foundation
import SwiftUI

enum JSONValue: Decodable {
    case object([String: JSONValue])
    case array([JSONValue])
    case string(String)
    case number(Double)
    case bool(Bool)
    case null

    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let v = try? container.decode([String: JSONValue].self) { self = .object(v) }
        else if let v = try? container.decode([JSONValue].self) { self = .array(v) }
        else if let v = try? container.decode(String.self) { self = .string(v) }
        else if let v = try? container.decode(Double.self) { self = .number(v) }
        else if let v = try? container.decode(Bool.self) { self = .bool(v) }
        else { self = .null }
    }
}

struct MasterDesignSystem: Decodable {
    let tokenSets: [String: JSONValue]
}

struct DesignTokens {
    private let values: [String: String]

    init(values: [String: String]) { self.values = values }

    static func loadFromBundle() -> DesignTokens {
        guard let url = Bundle.main.url(forResource: "master-design-system", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let system = try? JSONDecoder().decode(MasterDesignSystem.self, from: data)
        else { return .fallback }

        var prefixed: [String: String] = [:]
        var bare: [String: String] = [:]

        for (setName, jsonValue) in system.tokenSets {
            Self.flatten(jsonValue: jsonValue, prefix: setName, output: &prefixed)
            Self.flatten(jsonValue: jsonValue, prefix: "", output: &bare)
        }

        var merged = bare
        for (k, v) in prefixed { merged[k] = v }

        return DesignTokens(values: merged)
    }

    func resolvedValue(for tokenPath: String) -> String? {
        resolve(path: tokenPath, maxDepth: 12)
    }

    func color(_ tokenPath: String, fallback: Color = DSColors.accentBlueFallback) -> Color {
        guard let raw = resolvedValue(for: tokenPath), let c = Color(hex: raw) else { return fallback }
        return c
    }

    func dimension(_ tokenPath: String, fallback: CGFloat) -> CGFloat {
        guard let raw = resolvedValue(for: tokenPath) else { return fallback }
        let trimmed = raw.replacingOccurrences(of: "px", with: "").trimmingCharacters(in: .whitespacesAndNewlines)
        return CGFloat(Double(trimmed) ?? Double(fallback))
    }

    private func resolve(path: String, maxDepth: Int) -> String? {
        guard maxDepth > 0, let value = values[path] else { return nil }
        let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.hasPrefix("{"), trimmed.hasSuffix("}") else { return trimmed }
        let inner = String(trimmed.dropFirst().dropLast())
        return resolve(path: inner, maxDepth: maxDepth - 1)
    }

    private static func flatten(jsonValue: JSONValue, prefix: String, output: inout [String: String]) {
        switch jsonValue {
        case .object(let obj):
            if case .string(let leaf) = obj["$value"] {
                let key = prefix.isEmpty ? "" : prefix
                if !key.isEmpty { output[key] = leaf }
            } else {
                for (key, value) in obj {
                    if key.hasPrefix("$") { continue }
                    let next = prefix.isEmpty ? key : "\(prefix).\(key)"
                    flatten(jsonValue: value, prefix: next, output: &output)
                }
            }
        default: break
        }
    }

    static let fallback = DesignTokens(values: [
        "Mapped/Light.Surface.Base": "#f3f3f7",
        "Mapped/Dark.Surface.Base": "#000050",
        "Mapped/Light.Text.Strong": "#151721",
        "Mapped/Dark.Text.Strong": "#ffffff",
        "Mapped/Light.Text.Inverse-Strong": "#ffffff",
        "Mapped/Dark.Text.Inverse-Strong": "#151721",
        "Mapped/Light.Fills.Brand-Strong": "#1061ff",
        "Mapped/Dark.Fills.Brand-Strong": "#1061ff",
        "Spacing and Radius/Compact.Radius.MD": "12",
        "Spacing and Radius/Compact.Spacing.MD": "12",
        "Spacing and Radius/Compact.Spacing.LG": "16"
    ])
}

extension Color {
    init?(hex: String) {
        var cleaned = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        if cleaned.hasPrefix("#") { cleaned.removeFirst() }
        guard cleaned.count == 6 || cleaned.count == 8 else { return nil }
        var value: UInt64 = 0
        guard Scanner(string: cleaned).scanHexInt64(&value) else { return nil }
        if cleaned.count == 6 {
            self = Color(.sRGB,
                         red: Double((value >> 16) & 0xFF) / 255,
                         green: Double((value >> 8) & 0xFF) / 255,
                         blue: Double(value & 0xFF) / 255, opacity: 1)
        } else {
            self = Color(.sRGB,
                         red: Double((value >> 24) & 0xFF) / 255,
                         green: Double((value >> 16) & 0xFF) / 255,
                         blue: Double((value >> 8) & 0xFF) / 255,
                         opacity: Double(value & 0xFF) / 255)
        }
    }
}
