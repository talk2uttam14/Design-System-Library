import SwiftUI

struct DSToggle: View {
    let theme: DSTheme
    @State private var on1 = false
    @State private var on2 = true

    var body: some View {
        VStack(spacing: theme.spaceXS) {
            Toggle("Not Selected", isOn: $on1).tint(theme.accent)
            Toggle("Selected", isOn: $on2).tint(theme.accent)
        }
        .font(theme.fontSM)
    }
}
