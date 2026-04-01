import SwiftUI

struct DSLoader: View {
    let theme: DSTheme
    @State private var animate = false

    var body: some View {
        ProgressView()
            .progressViewStyle(.circular)
            .tint(theme.accent)
            .scaleEffect(animate ? 1.1 : 1)
            .onAppear {
                withAnimation(.easeInOut(duration: 1).repeatForever(autoreverses: true)) { animate = true }
            }
            .frame(maxWidth: .infinity, minHeight: theme.space3XL + theme.space3XL + theme.spaceXL)
    }
}
