import SwiftUI

enum DSRadioState: String, CaseIterable {
    case notSelected, selected, notSelectedDisabled, selectedDisabled
    case hover, pressed, focus, error

    var label: String {
        switch self {
        case .notSelected:         return "Not Selected"
        case .selected:            return "Selected"
        case .notSelectedDisabled: return "Not Selected-\nDisabled"
        case .selectedDisabled:    return "Selected-\nDisabled"
        case .hover:               return "Hover"
        case .pressed:             return "Pressed"
        case .focus:               return "Focus"
        case .error:               return "Error"
        }
    }
}

struct DSRadioButtons: View {
    let theme: DSTheme
    @State private var interactiveSelection = 1

    private let topRow: [DSRadioState] = [.notSelected, .selected, .notSelectedDisabled, .selectedDisabled]
    private let bottomRow: [DSRadioState] = [.hover, .pressed, .focus, .error]

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaceL) {

            // MARK: - State Matrix

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("State").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: theme.spaceM) {
                    ForEach(topRow, id: \.rawValue) { state in
                        radioCell(state: state)
                    }
                }

                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: theme.spaceM) {
                    ForEach(bottomRow, id: \.rawValue) { state in
                        radioCell(state: state)
                    }
                }
            }

            DSDivider(theme: theme)

            // MARK: - Interactive

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("Interactive").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                ForEach(0..<4, id: \.self) { idx in
                    Button {
                        withAnimation(.easeInOut(duration: 0.15)) {
                            interactiveSelection = idx
                        }
                    } label: {
                        HStack(spacing: theme.spaceXS) {
                            radioVisual(isSelected: interactiveSelection == idx, state: .notSelected)
                            Text(["Option Alpha", "Option Beta", "Option Gamma", "Option Delta"][idx])
                                .font(theme.fontSM)
                                .foregroundColor(theme.textStrong)
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }

            DSDivider(theme: theme)

            // MARK: - Disabled Interactive

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("Disabled").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                HStack(spacing: theme.spaceXS) {
                    radioVisual(isSelected: false, state: .notSelectedDisabled)
                    Text("Disabled option")
                        .font(theme.fontSM)
                        .foregroundColor(theme.textDisabled)
                }
                .opacity(0.5)

                HStack(spacing: theme.spaceXS) {
                    radioVisual(isSelected: true, state: .selectedDisabled)
                    Text("Selected disabled")
                        .font(theme.fontSM)
                        .foregroundColor(theme.textDisabled)
                }
                .opacity(0.5)
            }
        }
    }

    private func radioCell(state: DSRadioState) -> some View {
        VStack(spacing: theme.spaceXS) {
            radioVisual(isSelected: isChecked(state), state: state)
            Text(state.label)
                .font(theme.fontXS)
                .foregroundColor(theme.textWeaker)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private func isChecked(_ state: DSRadioState) -> Bool {
        [.selected, .selectedDisabled, .pressed, .focus].contains(state)
    }

    private func radioVisual(isSelected: Bool, state: DSRadioState) -> some View {
        ZStack {
            Circle()
                .stroke(ringColor(state), lineWidth: state == .focus ? theme.borderWidthFocus : theme.borderWidth + 0.4)
                .frame(width: theme.spaceL, height: theme.spaceL)
                .background(
                    Circle().fill(bgFill(state))
                )

            if state == .focus {
                Circle()
                    .stroke(theme.strokeFocus.opacity(0.3), lineWidth: theme.borderWidthFocus)
                    .frame(width: theme.spaceL + 6, height: theme.spaceL + 6)
            }

            if isSelected {
                Circle()
                    .fill(dotColor(state))
                    .frame(width: theme.spaceXS + 2, height: theme.spaceXS + 2)
            }
        }
        .frame(width: theme.spaceL + 8, height: theme.spaceL + 8)
    }

    private func ringColor(_ state: DSRadioState) -> Color {
        switch state {
        case .error:               return theme.error
        case .focus:               return theme.strokeFocus
        case .hover:               return theme.accent
        case .pressed:             return theme.accent
        case .selected:            return theme.accent
        case .notSelectedDisabled, .selectedDisabled: return theme.strokeDisabled
        default:                   return theme.strokeWeak
        }
    }

    private func dotColor(_ state: DSRadioState) -> Color {
        switch state {
        case .selectedDisabled: return theme.fillDisabled
        case .error:            return theme.error
        default:                return theme.accent
        }
    }

    private func bgFill(_ state: DSRadioState) -> Color {
        switch state {
        case .hover:   return theme.accentWeak
        case .pressed: return theme.accentWeak
        case .notSelectedDisabled, .selectedDisabled: return theme.fillDisabled.opacity(0.3)
        default:       return .clear
        }
    }
}
