import SwiftUI

struct DSProgressBar: View {
    let theme: DSTheme
    @State private var value: Double = 0.4

    var body: some View {
        VStack(spacing: theme.spaceXS) {
            Slider(value: $value).tint(theme.accent)
            GeometryReader { g in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: theme.radius2XS)
                        .fill(theme.accentWeak)
                        .frame(height: theme.space2XS)
                    RoundedRectangle(cornerRadius: theme.radius2XS)
                        .fill(theme.accent)
                        .frame(width: g.size.width * value, height: theme.space2XS)
                }
            }
            .frame(height: theme.spaceXS)
            HStack {
                Text("Label").font(theme.fontXS)
                Spacer()
                Text("\(Int(value * 100))%").font(theme.fontXS)
            }
        }
    }
}
