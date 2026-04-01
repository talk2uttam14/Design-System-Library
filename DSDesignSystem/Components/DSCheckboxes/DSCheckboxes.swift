import SwiftUI

struct DSCheckboxes: View {
    let theme: DSTheme
    @State private var checks: [Bool] = [false, true, false, true, false]

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaceL) {
            VStack(alignment: .leading, spacing: theme.spaceXS) {
                Text("States (visual)").font(theme.fontXSBold).foregroundColor(theme.textWeak)
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: theme.spaceS) {
                    DSCheckbox(state: .notSelected, theme: theme)
                    DSCheckbox(state: .hover, theme: theme)
                    DSCheckbox(state: .selected, theme: theme)
                    DSCheckbox(state: .error, theme: theme)
                    DSCheckbox(state: .emphasized, theme: theme)
                    DSCheckbox(state: .selectedEmphasized, theme: theme)
                    DSCheckbox(state: .notSelectedDisabled, theme: theme)
                    DSCheckbox(state: .selectedDisabled, theme: theme)
                }
            }

            DSDivider(theme: theme)

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("Interactive").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                DSInteractiveCheckbox(isSelected: $checks[0], label: "Accept terms and conditions", theme: theme)
                DSInteractiveCheckbox(isSelected: $checks[1], label: "Subscribe to newsletter", theme: theme)
                DSInteractiveCheckbox(isSelected: $checks[2], label: "Enable notifications", theme: theme)
                DSInteractiveCheckbox(isSelected: $checks[3], label: "Disabled (selected)", isDisabled: true, theme: theme)
                DSInteractiveCheckbox(isSelected: $checks[4], label: "Error state", isError: true, theme: theme)
            }
        }
    }
}
