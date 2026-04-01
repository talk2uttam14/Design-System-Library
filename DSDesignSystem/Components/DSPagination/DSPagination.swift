import SwiftUI

struct DSPagination: View {
    let theme: DSTheme
    @State private var pages = 4
    @State private var current = 0

    var body: some View {
        VStack(spacing: theme.spaceXS) {
            Stepper("Pages: \(pages)", value: $pages, in: 2...8)
                .font(theme.fontSM)
            HStack(spacing: theme.space2XS) {
                ForEach(0..<pages, id: \.self) { idx in
                    Capsule()
                        .fill(idx == current ? theme.fillBrandStrong : theme.fillDisabled)
                        .frame(
                            width: idx == current ? theme.spaceXL : theme.spaceXS,
                            height: theme.space2XS
                        )
                        .onTapGesture { current = idx }
                }
            }
        }
    }
}
