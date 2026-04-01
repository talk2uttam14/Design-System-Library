import SwiftUI

// MARK: - Enums

enum DSControlSize: Hashable {
    case large, medium, small
    func height(_ t: DSTheme) -> CGFloat {
        switch self { case .large: return t.buttonHeightLG; case .medium: return t.buttonHeightMD; case .small: return t.buttonHeightSM }
    }
}
enum DSControlState: Hashable { case `default`, hover, focus, disabled }
enum DSButtonVariant: Hashable { case primary, secondary, tertiary }
enum DSButtonTone: Hashable {
    case brand, neutral, destructive
    var label: String { switch self { case .brand: return "Brand"; case .neutral: return "Neutral"; case .destructive: return "Destructive" } }
}

// MARK: - DSButton

struct DSButton: View {
    let title: String
    let variant: DSButtonVariant
    let tone: DSButtonTone
    let size: DSControlSize
    let state: DSControlState
    let theme: DSTheme

    var body: some View {
        Text(title)
            .font(theme.fontXSBold)
            .frame(minWidth: theme.buttonHeightSM)
            .frame(height: size.height(theme))
            .padding(.horizontal, theme.buttonPaddingH)
            .foregroundColor(variant == .primary ? theme.textInverseStrong : toneBase)
            .background(variant == .primary ? toneBase : (variant == .tertiary ? toneBase.opacity(0.14) : theme.bgItemBackground))
            .overlay(
                RoundedRectangle(cornerRadius: theme.buttonCornerRadius)
                    .stroke(toneBase.opacity(state == .focus ? 1 : 0.6), lineWidth: variant == .secondary ? theme.buttonBorderWidth : 0)
            )
            .opacity(state == .disabled ? 0.35 : 1)
            .clipShape(RoundedRectangle(cornerRadius: theme.buttonCornerRadius))
    }

    private var toneBase: Color {
        switch tone { case .brand: return theme.accent; case .neutral: return theme.textStrong; case .destructive: return theme.error }
    }
}

// MARK: - DSIconButton

struct DSIconButton: View {
    let symbol: String
    let tone: DSButtonTone
    let variant: DSButtonVariant
    let size: DSControlSize
    let state: DSControlState
    let theme: DSTheme

    var body: some View {
        DSButton(title: "", variant: variant, tone: tone, size: size, state: state, theme: theme)
            .overlay(
                Image(systemName: symbol)
                    .font(.system(size: max(size.height(theme) * 0.32, theme.iconSizeSM), weight: .bold))
                    .foregroundColor(variant == .primary ? theme.textInverseStrong : theme.accent)
            )
    }
}

// MARK: - DSAlertView

enum DSAlertTone: Hashable { case brand, success, warning, error, information, neutral }
enum DSAlertSize { case small, large }

struct DSAlertView: View {
    let tone: DSAlertTone
    let size: DSAlertSize
    let message: String
    let theme: DSTheme

    var body: some View {
        HStack(spacing: theme.alertGap) {
            Image(systemName: "diamond.fill").font(.system(size: theme.iconSizeSM * 0.6))
            Text(message)
                .font(size == .small ? theme.fontXS : theme.fontSM)
                .lineLimit(size == .small ? 1 : 2)
            Spacer(minLength: 0)
        }
        .foregroundColor(toneColor)
        .padding(.horizontal, theme.alertPaddingH)
        .padding(.vertical, size == .small ? theme.alertPaddingVSmall : theme.alertPaddingVLarge)
        .background(toneColor.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: theme.alertCornerRadius))
    }

    private var toneColor: Color {
        switch tone {
        case .brand: return theme.accent
        case .success: return theme.success
        case .warning: return theme.warning
        case .error: return theme.error
        case .information: return theme.fillInfoStrong
        case .neutral: return theme.textWeak
        }
    }
}

// MARK: - DSButtonGroup

struct DSButtonGroup: View {
    let items: [String]
    @Binding var selectedIndex: Int
    let horizontal: Bool
    let theme: DSTheme

    var body: some View {
        Group {
            if horizontal { HStack(spacing: theme.spaceXS) { buttons } }
            else { VStack(spacing: theme.spaceXS) { buttons } }
        }
    }

    @ViewBuilder private var buttons: some View {
        ForEach(Array(items.enumerated()), id: \.offset) { idx, item in
            DSButton(title: item, variant: idx == selectedIndex ? .primary : .secondary, tone: .brand, size: .large, state: .default, theme: theme)
                .onTapGesture { selectedIndex = idx }
                .frame(maxWidth: horizontal ? nil : .infinity)
        }
    }
}

// MARK: - DSBreadcrumbs

struct DSBreadcrumbs: View {
    let items: [String]
    let theme: DSTheme

    var body: some View {
        HStack(spacing: theme.space2XS) {
            ForEach(Array(items.enumerated()), id: \.offset) { index, item in
                Text(item)
                    .font(index == items.count - 1 ? theme.fontXSBold : theme.fontXS)
                    .foregroundColor(theme.textWeak)
                if index < items.count - 1 {
                    Text("/").font(theme.fontXS).foregroundColor(theme.textWeaker)
                }
            }
            Spacer()
        }
    }
}

// MARK: - DSChip

struct DSChip: View {
    let text: String
    let selected: Bool
    let icon: String?
    let trailingIcon: String?
    let theme: DSTheme

    var body: some View {
        HStack(spacing: theme.chipGap) {
            if let icon = icon { Image(systemName: icon).font(.system(size: theme.iconSizeSM)) }
            Text(text).font(theme.fontXSBold)
            if let trailingIcon = trailingIcon { Image(systemName: trailingIcon).font(.system(size: theme.iconSizeSM)) }
        }
        .foregroundColor(selected ? theme.accent : theme.textWeak)
        .padding(.horizontal, theme.chipPaddingH)
        .padding(.vertical, theme.chipPaddingV)
        .background(selected ? theme.accentWeak : theme.bgItemBackground)
        .overlay(
            RoundedRectangle(cornerRadius: theme.chipCornerRadius)
                .stroke(selected ? theme.strokeSelected : theme.strokeWeak, lineWidth: theme.chipBorderWidth)
        )
        .clipShape(RoundedRectangle(cornerRadius: theme.chipCornerRadius))
    }
}

// MARK: - DSCheckbox

enum DSCheckboxState { case notSelected, hover, selected, error, emphasized, selectedEmphasized, notSelectedDisabled, selectedDisabled }

struct DSCheckbox: View {
    let state: DSCheckboxState
    let theme: DSTheme

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: theme.checkboxCornerRadius)
                .stroke(border, lineWidth: theme.checkboxBorderWidth)
                .frame(width: theme.checkboxSize, height: theme.checkboxSize)
                .background(fill.clipShape(RoundedRectangle(cornerRadius: theme.checkboxCornerRadius)))
            if checked {
                Image(systemName: "checkmark")
                    .font(.system(size: theme.iconSizeSM * 0.7, weight: .bold))
                    .foregroundColor(disabled ? theme.textDisabled : theme.textInverseStrong)
            }
        }
        .frame(width: theme.checkboxSize + 4, height: theme.checkboxSize + 4)
        .opacity(disabled ? 0.45 : 1)
    }

    private var checked: Bool { state == .selected || state == .selectedEmphasized || state == .selectedDisabled }
    private var disabled: Bool { state == .notSelectedDisabled || state == .selectedDisabled }
    private var fill: Color {
        switch state {
        case .selected, .selectedEmphasized: return theme.accent
        case .hover: return theme.accentWeak
        case .notSelectedDisabled, .selectedDisabled: return theme.fillDisabled
        default: return .clear
        }
    }
    private var border: Color {
        switch state {
        case .error: return theme.error
        case .emphasized, .selectedEmphasized, .selected: return theme.accent
        case .notSelectedDisabled, .selectedDisabled: return theme.strokeDisabled
        default: return theme.strokeWeak
        }
    }
}

// MARK: - DSInteractiveCheckbox (Tappable)

struct DSInteractiveCheckbox: View {
    @Binding var isSelected: Bool
    let label: String
    let isDisabled: Bool
    let isError: Bool
    let theme: DSTheme

    init(isSelected: Binding<Bool>, label: String = "", isDisabled: Bool = false, isError: Bool = false, theme: DSTheme) {
        self._isSelected = isSelected
        self.label = label
        self.isDisabled = isDisabled
        self.isError = isError
        self.theme = theme
    }

    private var resolvedState: DSCheckboxState {
        if isDisabled { return isSelected ? .selectedDisabled : .notSelectedDisabled }
        if isError { return .error }
        return isSelected ? .selected : .notSelected
    }

    var body: some View {
        Button {
            guard !isDisabled else { return }
            isSelected.toggle()
        } label: {
            HStack(spacing: theme.spaceXS) {
                DSCheckbox(state: resolvedState, theme: theme)
                if !label.isEmpty {
                    Text(label)
                        .font(theme.fontSM)
                        .foregroundColor(isDisabled ? theme.textDisabled : theme.textStrong)
                }
            }
        }
        .buttonStyle(PlainButtonStyle())
        .disabled(isDisabled)
    }
}

// MARK: - DSCard

enum DSCardStyle { case elevated, outlined, filled }

struct DSCard<Content: View>: View {
    let style: DSCardStyle
    let theme: DSTheme
    @ViewBuilder let content: () -> Content

    var body: some View {
        content()
            .background(background)
            .overlay(
                RoundedRectangle(cornerRadius: theme.cardCornerRadius)
                    .stroke(strokeColor, lineWidth: style == .outlined ? theme.cardBorderWidth : 0)
            )
            .clipShape(RoundedRectangle(cornerRadius: theme.cardCornerRadius))
            .shadow(color: shadowColor, radius: style == .elevated ? 8 : 0, y: style == .elevated ? 4 : 0)
    }

    private var background: Color {
        switch style {
        case .elevated: return theme.bgCard
        case .outlined: return theme.bgCard
        case .filled:   return theme.fillBrandWeaker
        }
    }

    private var strokeColor: Color {
        style == .outlined ? theme.strokeWeak : .clear
    }

    private var shadowColor: Color {
        style == .elevated ? theme.fillStrong.opacity(0.08) : .clear
    }
}

// MARK: - DSPromoCard

struct DSPromoCard: View {
    let title: String
    let subtitle: String
    let price: String?
    let ctaLabel: String
    let imageName: String?
    let gradient: Bool
    let theme: DSTheme

    init(title: String, subtitle: String = "", price: String? = nil, ctaLabel: String = "Discover now", imageName: String? = nil, gradient: Bool = true, theme: DSTheme) {
        self.title = title
        self.subtitle = subtitle
        self.price = price
        self.ctaLabel = ctaLabel
        self.imageName = imageName
        self.gradient = gradient
        self.theme = theme
    }

    var body: some View {
        VStack(alignment: .leading, spacing: theme.promoCardGap) {
            if let imageName = imageName {
                Image(systemName: imageName)
                    .font(.system(size: theme.iconSizeLG * 1.5))
                    .foregroundColor(.white.opacity(0.9))
                    .frame(maxWidth: .infinity, minHeight: theme.space3XL * 1.5, alignment: .center)
            }

            Text(title)
                .font(theme.fontLGBold)
                .foregroundColor(.white)
                .lineLimit(2)

            if !subtitle.isEmpty {
                Text(subtitle)
                    .font(theme.fontXS)
                    .foregroundColor(.white.opacity(0.7))
                    .lineLimit(2)
            }

            if let price = price {
                Text(price)
                    .font(theme.fontH3)
                    .foregroundColor(.white)
                    .padding(.top, theme.space2XS)
            }

            Spacer(minLength: 0)

            Button {} label: {
                Text(ctaLabel)
                    .font(theme.fontXSBold)
                    .foregroundColor(theme.accent)
                    .padding(.horizontal, theme.promoCardPadding)
                    .padding(.vertical, theme.spaceXS)
                    .background(Color.white)
                    .clipShape(Capsule())
            }
        }
        .padding(theme.promoCardPadding)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            Group {
                if gradient {
                    LinearGradient(
                        colors: [theme.bgBrand, theme.bgBrand.opacity(0.7), theme.bgAlternative],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                } else {
                    theme.bgBrand
                }
            }
        )
        .clipShape(RoundedRectangle(cornerRadius: theme.promoCardCornerRadius))
    }
}

// MARK: - DSPlanCard

struct DSPlanCard: View {
    let planName: String
    let price: String
    let validity: String
    let isSelected: Bool
    let theme: DSTheme

    var body: some View {
        VStack(alignment: .leading, spacing: theme.cardGap) {
            Text(planName)
                .font(theme.fontSMBold)
                .foregroundColor(isSelected ? .white : theme.textStrong)

            HStack(alignment: .firstTextBaseline, spacing: theme.space2XS) {
                Text(price)
                    .font(theme.fontH4)
                    .foregroundColor(isSelected ? .white : theme.accent)
                Text(validity)
                    .font(theme.fontXS)
                    .foregroundColor(isSelected ? .white.opacity(0.7) : theme.textWeak)
            }

            Spacer(minLength: 0)

            Button {} label: {
                Text("Select")
                    .font(theme.fontXSBold)
                    .foregroundColor(isSelected ? theme.accent : .white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, theme.spaceXS)
                    .background(isSelected ? Color.white : theme.accent)
                    .clipShape(Capsule())
            }
        }
        .padding(theme.cardPadding)
        .frame(minHeight: theme.space3XL * 3)
        .background(isSelected ? theme.bgBrand : theme.bgCard)
        .overlay(
            RoundedRectangle(cornerRadius: theme.cardCornerRadius)
                .stroke(isSelected ? .clear : theme.strokeWeak, lineWidth: theme.cardBorderWidth)
        )
        .clipShape(RoundedRectangle(cornerRadius: theme.cardCornerRadius))
    }
}

// MARK: - DSCarouselIndicator

struct DSCarouselIndicator: View {
    let total: Int
    let current: Int
    let style: DSCarouselIndicatorStyle
    let theme: DSTheme

    enum DSCarouselIndicatorStyle { case dots, line, numbered }

    var body: some View {
        HStack(spacing: theme.space2XS) {
            switch style {
            case .dots:
                ForEach(0..<total, id: \.self) { idx in
                    Circle()
                        .fill(idx == current ? theme.accent : theme.fillWeak)
                        .frame(width: idx == current ? theme.iconSizeSM : theme.space2XS + 2,
                               height: idx == current ? theme.iconSizeSM : theme.space2XS + 2)
                        .animation(.easeInOut(duration: 0.2), value: current)
                }
            case .line:
                ForEach(0..<total, id: \.self) { idx in
                    Capsule()
                        .fill(idx == current ? theme.accent : theme.fillWeak)
                        .frame(width: idx == current ? theme.spaceL : theme.spaceS, height: theme.space3XS)
                        .animation(.easeInOut(duration: 0.2), value: current)
                }
            case .numbered:
                ForEach(0..<total, id: \.self) { idx in
                    ZStack {
                        Circle()
                            .fill(idx == current ? theme.accent : theme.fillWeaker)
                            .frame(width: theme.iconSizeMD, height: theme.iconSizeMD)
                        Text("\(idx + 1)")
                            .font(theme.fontXSBold)
                            .foregroundColor(idx == current ? theme.textInverseStrong : theme.textWeak)
                    }
                }
            }
        }
    }
}

// MARK: - DSCarousel

struct DSCarousel<Content: View>: View {
    let pageCount: Int
    @Binding var currentPage: Int
    let indicatorStyle: DSCarouselIndicator.DSCarouselIndicatorStyle
    let theme: DSTheme
    @ViewBuilder let content: (Int) -> Content

    var body: some View {
        VStack(spacing: theme.spaceS) {
            TabView(selection: $currentPage) {
                ForEach(0..<pageCount, id: \.self) { index in
                    content(index)
                        .tag(index)
                        .padding(.horizontal, theme.space2XS)
                }
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            .animation(.easeInOut, value: currentPage)

            DSCarouselIndicator(total: pageCount, current: currentPage, style: indicatorStyle, theme: theme)
        }
    }
}

// MARK: - DSDivider

struct DSDivider: View {
    let theme: DSTheme
    var body: some View {
        Rectangle()
            .fill(theme.strokeWeak)
            .frame(height: DSVar.compDivider.height)
    }
}
