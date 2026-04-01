import SwiftUI

struct DSNumberedLine: View {
    let theme: DSTheme
    @State private var size: DSControlSize = .medium

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaceS) {
            Picker("Size", selection: $size) {
                Text("Small").tag(DSControlSize.small)
                Text("Medium").tag(DSControlSize.medium)
                Text("Large").tag(DSControlSize.large)
            }
            .pickerStyle(.segmented)

            HStack(spacing: theme.spaceXS) {
                Text("1")
                    .font(.system(size: theme.fontSizeXS, weight: .bold))
                    .foregroundColor(theme.accent)
                    .frame(width: circleSize, height: circleSize)
                    .background(theme.accentWeak)
                    .clipShape(RoundedRectangle(cornerRadius: theme.radiusXS))
                Text("Label")
                    .font(labelFont)
            }
        }
    }

    private var circleSize: CGFloat {
        switch size {
        case .large: return theme.spaceXL
        case .medium: return theme.spaceL
        default: return theme.spaceM
        }
    }

    private var labelFont: Font {
        switch size {
        case .large: return theme.fontSMBold
        case .medium: return theme.fontXSBold
        default: return theme.fontXSBold
        }
    }
}
