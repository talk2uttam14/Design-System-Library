import SwiftUI
import UIKit

enum DSSpacing {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 20
}

enum DSRadius {
    static let sm: CGFloat = 6
    static let md: CGFloat = 10
    static let lg: CGFloat = 12
    static let xl: CGFloat = 16
    static let pill: CGFloat = 999
}

enum DSTypographyRole {
    case title, headline, body, footnote, caption, tiny

    var fallbackSize: CGFloat {
        switch self {
        case .title: return 28
        case .headline: return 17
        case .body: return 14
        case .footnote: return 12
        case .caption: return 10
        case .tiny: return 9
        }
    }

    var textStyle: UIFont.TextStyle {
        switch self {
        case .title: return .largeTitle
        case .headline: return .headline
        case .body: return .body
        case .footnote: return .footnote
        case .caption: return .caption1
        case .tiny: return .caption2
        }
    }
}

enum DSTypography {
    static func uiFont(size: CGFloat, weight: UIFont.Weight, textStyle: UIFont.TextStyle) -> UIFont {
        let base = UIFont.systemFont(ofSize: size, weight: weight)
        return UIFontMetrics(forTextStyle: textStyle).scaledFont(for: base)
    }

    static func font(size: CGFloat, weight: UIFont.Weight, textStyle: UIFont.TextStyle) -> Font {
        Font(uiFont(size: size, weight: weight, textStyle: textStyle) as CTFont)
    }
}
