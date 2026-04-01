import SwiftUI

struct DSTags: View {
    let theme: DSTheme

    private var weakTags: [(String, Color, Color)] {
        [
            ("Brand",       theme.fillBrandWeaker,  theme.accent),
            ("Success",     theme.fillSuccessWeak,  theme.success),
            ("Warning",     theme.fillWarningWeak,  theme.warning),
            ("Error",       theme.fillErrorWeak,    theme.error),
            ("Information", theme.fillInfoWeak,     theme.textInformation),
            ("Neutral",     theme.fillHover,        theme.textWeak),
        ]
    }

    private var strongTags: [(String, Color, Color)] {
        [
            ("Brand",       theme.fillBrandStrong,   theme.textInverseStrong),
            ("Success",     theme.fillSuccessStrong,  theme.textInverseStrong),
            ("Warning",     theme.fillWarningStrong,  theme.textInverseStrong),
            ("Error",       theme.fillErrorStrong,    theme.textInverseStrong),
            ("Information", theme.fillInfoStrong,     theme.textInverseStrong),
            ("Neutral",     theme.fillInverseStrong,  theme.textInverseStrong),
        ]
    }

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaceL) {

            // MARK: - Weak

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("Weak").font(theme.fontXSBold).foregroundColor(theme.textWeak)
                ForEach(weakTags, id: \.0) { item in
                    HStack {
                        tag("Label", bg: item.1, fg: item.2)
                        Spacer()
                        Text(item.0)
                            .font(theme.fontXS)
                            .foregroundColor(theme.textWeaker)
                    }
                }
            }

            DSDivider(theme: theme)

            // MARK: - Strong

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("Strong").font(theme.fontXSBold).foregroundColor(theme.textWeak)
                ForEach(strongTags, id: \.0) { item in
                    HStack {
                        tag("Label", bg: item.1, fg: item.2)
                        Spacer()
                        Text(item.0)
                            .font(theme.fontXS)
                            .foregroundColor(theme.textWeaker)
                    }
                }
            }
        }
    }

    private func tag(_ t: String, bg: Color, fg: Color) -> some View {
        HStack(spacing: theme.space2XS) {
            Image(systemName: "diamond")
                .font(.system(size: theme.iconSizeSM * 0.8))
            Text(t).font(theme.fontXSBold)
        }
        .padding(.horizontal, theme.spaceXS)
        .padding(.vertical, theme.space2XS)
        .background(bg)
        .foregroundColor(fg)
        .clipShape(Capsule())
    }
}
