import SwiftUI

struct DSStepper: View {
    let theme: DSTheme
    @State private var value = 1

    var body: some View {
        HStack(spacing: theme.spaceS) {
            Button(action: { value = max(0, value - 1) }) {
                Image(systemName: "minus")
                    .font(.system(size: theme.iconSizeMD))
            }
            Text(String(format: "%02d", value))
                .font(theme.fontMDBold)
            Button(action: { value = min(99, value + 1) }) {
                Image(systemName: "plus")
                    .font(.system(size: theme.iconSizeMD))
            }
        }
        .padding(theme.spaceXS)
        .background(theme.bgBase)
        .foregroundColor(theme.textStrong)
        .overlay(
            RoundedRectangle(cornerRadius: theme.radiusPill)
                .stroke(theme.strokeWeak, lineWidth: theme.borderWidth)
        )
        .clipShape(RoundedRectangle(cornerRadius: theme.radiusPill))
    }
}
