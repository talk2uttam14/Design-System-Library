import SwiftUI

struct DSIconButtons: View {
    let theme: DSTheme
    private let sizes: [DSControlSize] = [.large, .medium, .small]
    private let states: [DSControlState] = [.default, .hover, .focus, .disabled]

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaceS) {
            ForEach(states, id: \.self) { state in
                HStack(spacing: theme.spaceS) {
                    ForEach(sizes, id: \.self) { size in
                        DSIconButton(symbol: "diamond", tone: .brand, variant: .primary, size: size, state: state, theme: theme)
                    }
                }
            }
        }
    }
}
