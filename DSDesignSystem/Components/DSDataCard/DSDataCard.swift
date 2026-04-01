import SwiftUI

struct DSDataCard: View {
    let theme: DSTheme
    @State private var tab = 1

    var body: some View {
        VStack(spacing: theme.spaceS) {
            Text("Data Plan").font(theme.fontXS).foregroundColor(theme.textWeak)
            GeometryReader { geo in
                Path { p in
                    let w = geo.size.width; let h = geo.size.height
                    p.move(to: CGPoint(x: 0, y: h * 0.7))
                    p.addLine(to: CGPoint(x: w * 0.2, y: h * 0.6))
                    p.addLine(to: CGPoint(x: w * 0.4, y: h * 0.75))
                    p.addLine(to: CGPoint(x: w * 0.6, y: h * 0.45))
                    p.addLine(to: CGPoint(x: w * 0.8, y: h * 0.65))
                    p.addLine(to: CGPoint(x: w, y: h * 0.4))
                }
                .stroke(theme.accent, lineWidth: theme.borderWidthFocus)
            }
            .frame(height: theme.space3XL + theme.spaceXL)

            HStack {
                ForEach(0..<3) { i in
                    Button("Label") { tab = i }
                        .font(theme.fontXS)
                        .padding(.horizontal, theme.spaceXS)
                        .padding(.vertical, theme.space2XS)
                        .background(tab == i ? theme.accentWeak : theme.bgRaised)
                        .foregroundColor(theme.textStrong)
                        .clipShape(Capsule())
                }
            }
        }
        .padding(theme.spaceS)
        .background(theme.bgCard)
        .clipShape(RoundedRectangle(cornerRadius: theme.radiusXS))
    }
}
