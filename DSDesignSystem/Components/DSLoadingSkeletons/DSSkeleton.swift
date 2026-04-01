import SwiftUI

struct DSSkeleton: View {
    let theme: DSTheme
    @State private var phase: CGFloat = -1

    var body: some View {
        VStack(spacing: theme.spaceS) {
            RoundedRectangle(cornerRadius: theme.radiusPill)
                .fill(shimmer)
                .frame(width: theme.chipHeight, height: theme.chipHeight)
            RoundedRectangle(cornerRadius: theme.radiusXS)
                .fill(shimmer)
                .frame(height: theme.spaceS)
            RoundedRectangle(cornerRadius: theme.radiusXS)
                .fill(shimmer)
                .frame(width: theme.space3XL + theme.space3XL + theme.spaceXL, height: theme.spaceS)
        }
        .frame(maxWidth: .infinity, minHeight: theme.space3XL + theme.space3XL + theme.spaceXL)
        .onAppear {
            withAnimation(.linear(duration: 1.4).repeatForever(autoreverses: false)) { phase = 2 }
        }
    }

    private var shimmer: LinearGradient {
        LinearGradient(colors: [theme.bgBase, theme.accentWeak, theme.bgBase],
                       startPoint: UnitPoint(x: phase - 1, y: 0.5),
                       endPoint: UnitPoint(x: phase, y: 0.5))
    }
}
