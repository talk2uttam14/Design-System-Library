import SwiftUI

struct DSButtons: View {
    let theme: DSTheme
    @State private var tappedButton: String?
    private let tones: [DSButtonTone] = [.brand, .neutral, .destructive]
    private let variants: [DSButtonVariant] = [.primary, .secondary, .tertiary]
    private let states: [DSControlState] = [.default, .hover, .focus, .disabled]
    private let sizes: [DSControlSize] = [.large, .medium, .small]

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaceL) {

            // MARK: - Types

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("Types").font(theme.fontXSBold).foregroundColor(theme.textWeak)
                ForEach(tones, id: \.self) { tone in
                    HStack(spacing: theme.spaceXS) {
                        ForEach(variants, id: \.self) { variant in
                            Button {
                                withAnimation(.easeInOut(duration: 0.15)) {
                                    tappedButton = "\(tone)-\(variant)"
                                }
                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                                    tappedButton = nil
                                }
                            } label: {
                                DSButton(title: "Label", variant: variant, tone: tone, size: .medium, state: .default, theme: theme)
                            }
                            .buttonStyle(PlainButtonStyle())
                            .scaleEffect(tappedButton == "\(tone)-\(variant)" ? 0.95 : 1)
                        }
                    }
                }
            }

            DSDivider(theme: theme)

            // MARK: - Tone

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("Tone").font(theme.fontXSBold).foregroundColor(theme.textWeak)
                ForEach(variants, id: \.self) { variant in
                    HStack(spacing: theme.spaceXS) {
                        ForEach(tones, id: \.self) { tone in
                            DSButton(title: "Label", variant: variant, tone: tone, size: .medium, state: .default, theme: theme)
                        }
                    }
                }
            }

            DSDivider(theme: theme)

            // MARK: - State

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("State").font(theme.fontXSBold).foregroundColor(theme.textWeak)
                ForEach(states, id: \.self) { state in
                    HStack(spacing: theme.spaceXS) {
                        DSButton(title: "Label", variant: .primary, tone: .brand, size: .medium, state: state, theme: theme)
                        DSButton(title: "Label", variant: .secondary, tone: .brand, size: .medium, state: state, theme: theme)
                        Text(stateLabel(state))
                            .font(theme.fontXS)
                            .foregroundColor(theme.textWeaker)
                    }
                }
            }

            DSDivider(theme: theme)

            // MARK: - Size

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("Size").font(theme.fontXSBold).foregroundColor(theme.textWeak)
                ForEach(sizes, id: \.self) { size in
                    HStack(spacing: theme.spaceXS) {
                        ForEach(tones, id: \.self) { tone in
                            Button {} label: {
                                DSButton(title: "Label", variant: .primary, tone: tone, size: size, state: .default, theme: theme)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                        Text(sizeLabel(size))
                            .font(theme.fontXS)
                            .foregroundColor(theme.textWeaker)
                    }
                }
            }
        }
    }

    private func stateLabel(_ state: DSControlState) -> String {
        switch state {
        case .default:  return "Default"
        case .hover:    return "Hover"
        case .focus:    return "Focus"
        case .disabled: return "Disabled"
        }
    }

    private func sizeLabel(_ size: DSControlSize) -> String {
        switch size {
        case .large:  return "Large"
        case .medium: return "Medium"
        case .small:  return "Small"
        }
    }
}
