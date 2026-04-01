import SwiftUI

struct DSAccordion: View {
    let theme: DSTheme
    @State private var expandedIndex: Int = 1

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaceM) {
            Text("Accordion")
                .font(theme.fontXS)
                .foregroundColor(theme.textWeak)
            VStack(spacing: theme.spaceXS) {
                ForEach(0..<5, id: \.self) { idx in
                    accordionRow(index: idx, expanded: expandedIndex == idx)
                        .onTapGesture { expandedIndex = (expandedIndex == idx) ? -1 : idx }
                }
            }
            Text("Default")
                .font(theme.fontXS)
                .foregroundColor(theme.textMobily)
                .frame(maxWidth: .infinity)
        }
    }

    private func accordionRow(index: Int, expanded: Bool) -> some View {
        VStack(spacing: 0) {
            HStack(spacing: theme.accordionGap) {
                Image(systemName: "diamond")
                    .font(.system(size: theme.iconSizeSM))
                    .foregroundColor(theme.iconNeutral)
                Text(String(format: "%02d", index + 1))
                    .font(theme.fontXSBold)
                    .foregroundColor(theme.textStrong)
                Text("Label")
                    .font(theme.fontSMBold)
                    .foregroundColor(theme.textStrong)
                Spacer()
                Image(systemName: expanded ? "chevron.up" : "chevron.down")
                    .font(.system(size: theme.iconSizeMD, weight: .semibold))
                    .foregroundColor(theme.iconNeutral)
            }
            .padding(.horizontal, theme.accordionPaddingH)
            .padding(.vertical, theme.accordionPaddingV)

            if expanded {
                VStack(alignment: .leading, spacing: theme.accordionGap) {
                    Text("Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.")
                        .font(theme.fontXS)
                        .foregroundColor(theme.textWeak)
                }
                .padding(.horizontal, theme.accordionPaddingH)
                .padding(.bottom, theme.accordionPaddingV)

                HStack(spacing: theme.accordionGap) {
                    Button("Label") {}
                        .font(theme.fontXSBold)
                        .padding(.horizontal, theme.accordionPaddingH)
                        .padding(.vertical, theme.spaceXS)
                        .background(theme.accent)
                        .foregroundColor(theme.textInverseStrong)
                        .clipShape(Capsule())
                    Text("Label")
                        .font(theme.fontXS)
                        .foregroundColor(theme.textWeak)
                    Spacer()
                }
                .padding(.horizontal, theme.accordionPaddingH)
                .padding(.bottom, theme.accordionPaddingV)
            }
        }
        .background(theme.accordionBgColor)
        .overlay(
            RoundedRectangle(cornerRadius: theme.accordionCornerRadius)
                .stroke(theme.accordionBorderColor, lineWidth: theme.accordionBorderWidth)
        )
        .clipShape(RoundedRectangle(cornerRadius: theme.accordionCornerRadius))
    }
}
