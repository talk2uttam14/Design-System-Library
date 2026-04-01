import SwiftUI

struct DSChips: View {
    let theme: DSTheme

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaceM) {
            HStack(spacing: theme.spaceS) {
                DSChip(text: "Label", selected: false, icon: nil, trailingIcon: nil, theme: theme)
                DSChip(text: "Label", selected: true, icon: nil, trailingIcon: nil, theme: theme)
            }
            HStack(spacing: theme.spaceS) {
                DSChip(text: "Label", selected: false, icon: "diamond", trailingIcon: nil, theme: theme)
                DSChip(text: "Label", selected: false, icon: nil, trailingIcon: "diamond", theme: theme)
            }
        }
    }
}
