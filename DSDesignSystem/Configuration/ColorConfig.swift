import SwiftUI

enum DSColors {
    static let white = Color.white
    static let black = Color.black
    static let gray = Color.gray

    static let accentBlueFallback = Color.blue
    static let successGreenFallback = Color.green
    static let warningOrangeFallback = Color.orange
    static let errorRedFallback = Color.red

    static let neutralBackground = Color(.systemGray6)
    static let labelPrimary = Color(.label)
    static let labelSecondary = Color(.secondaryLabel)

    static let componentDarkBackground = Color(hex: "#000050") ?? Color(red: 0, green: 0, blue: 0.31)
    static let white75 = Color.white.opacity(0.75)
    static let white16 = Color.white.opacity(0.16)
    static let blue20 = Color.blue.opacity(0.2)
    static let gray20 = Color.gray.opacity(0.2)
    static let gray50 = Color.gray.opacity(0.5)
}
