import CoreFoundation

// ┌──────────────────────────────────────────────────────────────┐
// │  Auto-generated from Figma design tokens. DO NOT EDIT.     │
// │  Run: npm run build:tokens                                 │
// │  Source: tokens/Typography/Mobile.json                     │
// │          tokens/Spacing and Radius/Compact.json            │
// │          tokens/Mapped/Light.json & Dark.json              │
// └──────────────────────────────────────────────────────────────┘

enum DSVar {

    // MARK: - Spacing
    enum spacing {
        static let _3xs: CGFloat = 2
        static let xs: CGFloat = 8
        static let s: CGFloat = 12
        static let m: CGFloat = 16
        static let l: CGFloat = 20
        static let xl: CGFloat = 24
        static let _2xl: CGFloat = 32
        static let _2xs: CGFloat = 4
        static let _3xl: CGFloat = 48
    }

    // MARK: - Corner Radius
    enum radius {
        static let _2xs: CGFloat = 2
        static let xs: CGFloat = 8
        static let s: CGFloat = 16
        static let m: CGFloat = 24
        static let l: CGFloat = 32
        static let xl: CGFloat = 40
        static let _2xl: CGFloat = 48
    }

    // MARK: - Font Size
    enum fontSize {
        static let display1: CGFloat = 56
        static let heading1: CGFloat = 48
        static let heading2: CGFloat = 40
        static let heading3: CGFloat = 32
        static let heading4: CGFloat = 24
        static let xLarge: CGFloat = 20
        static let large: CGFloat = 18
        static let medium: CGFloat = 16
        static let small: CGFloat = 14
        static let display0: CGFloat = 56
        static let xSmall: CGFloat = 12
    }

    // MARK: - Line Height
    enum lineHeight {
        static let display1: CGFloat = 64
        static let heading1: CGFloat = 48
        static let heading2: CGFloat = 40
        static let heading3: CGFloat = 32
        static let heading4: CGFloat = 24
        static let xLarge: CGFloat = 28
        static let large: CGFloat = 28
        static let medium: CGFloat = 24
        static let small: CGFloat = 18
        static let xSmall: CGFloat = 16
    }

    // MARK: - Font Weight
    enum fontWeight {
        static let strong = "Bold"
        static let weak = "Regular"
    }

    // MARK: - Font Family
    enum fontFamily {
        static let heading = "Mobily_Headline_v6"
        static let body = "Mobily_Text_v6"
    }

    // MARK: - Grid
    enum grid {
        static let cols: CGFloat = 4
        static let gutter: CGFloat = 16
        static let margin: CGFloat = 16
    }

    // MARK: - Raw Spacing Scale (Compact)
    enum rawSpacing {
        static let s0: CGFloat = 0
        static let s2: CGFloat = 2
        static let s4: CGFloat = 4
        static let s8: CGFloat = 8
        static let s12: CGFloat = 12
        static let s16: CGFloat = 16
        static let s20: CGFloat = 20
        static let s24: CGFloat = 24
        static let s32: CGFloat = 32
        static let s40: CGFloat = 40
        static let s48: CGFloat = 48
        static let s56: CGFloat = 56
        static let s64: CGFloat = 64
        static let s80: CGFloat = 80
        static let s96: CGFloat = 96
        static let s128: CGFloat = 128
    }

    // MARK: - Raw Corner Radius Scale (Compact)
    enum rawRadius {
        static let r0: CGFloat = 0
        static let r2: CGFloat = 2
        static let r4: CGFloat = 4
        static let r8: CGFloat = 8
        static let r12: CGFloat = 12
        static let r16: CGFloat = 16
        static let r20: CGFloat = 20
        static let r24: CGFloat = 24
        static let r32: CGFloat = 32
        static let r40: CGFloat = 40
        static let r48: CGFloat = 48
        static let r56: CGFloat = 56
        static let r64: CGFloat = 64
        static let r80: CGFloat = 80
        static let r96: CGFloat = 96
        static let r128: CGFloat = 128
    }

    // MARK: - Semantic Color Paths
    // These are token path keys for runtime resolution via DSTheme

    enum colorButtons {
        static let brandHover = "Buttons.Brand-Hover"
        static let brandPressed = "Buttons.Brand-Pressed"
        static let brandStrong = "Buttons.Brand-Strong"
        static let brandWeak = "Buttons.Brand-Weak"
        static let brandWeaker = "Buttons.Brand-Weaker"
        static let disabled = "Buttons.Disabled"
        static let errorHover = "Buttons.Error-Hover"
        static let errorPressed = "Buttons.Error-Pressed"
        static let errorStrong = "Buttons.Error-Strong"
        static let errorWeak = "Buttons.Error-Weak"
        static let informationStrong = "Buttons.Information-Strong"
        static let informationWeak = "Buttons.Information-Weak"
        static let inverseDisabled = "Buttons.Inverse-Disabled"
        static let inverseHover = "Buttons.Inverse-Hover"
        static let inversePress = "Buttons.Inverse-Press"
        static let inverseStrong = "Buttons.Inverse-Strong"
        static let inverseWeak = "Buttons.Inverse-Weak"
        static let inverseWeaker = "Buttons.Inverse-Weaker"
        static let overaly = "Buttons.Overaly"
        static let primaryHover = "Buttons.Primary-Hover"
        static let primaryPressed = "Buttons.Primary-Pressed"
        static let primaryStrong = "Buttons.Primary-Strong"
        static let primaryWeak = "Buttons.Primary-Weak"
        static let primaryWeaker = "Buttons.Primary-Weaker"
        static let selected = "Buttons.Selected"
        static let successStrong = "Buttons.Success-Strong"
        static let successWeak = "Buttons.Success-weak"
        static let warningStrong = "Buttons.Warning-Strong"
        static let warningWeak = "Buttons.Warning-Weak"
    }

    enum colorFills {
        static let brandStrong = "Fills.Brand-Strong"
        static let brandWeak = "Fills.Brand-Weak"
        static let brandWeaker = "Fills.Brand-Weaker"
        static let disabled = "Fills.Disabled"
        static let errorStrong = "Fills.Error-Strong"
        static let errorWeak = "Fills.Error-weak"
        static let hover = "Fills.Hover"
        static let informationStrong = "Fills.Information-Strong"
        static let informationWeak = "Fills.Information-Weak"
        static let inverseDisabled = "Fills.Inverse-Disabled"
        static let inverseHover = "Fills.Inverse-Hover"
        static let inversePress = "Fills.Inverse-Press"
        static let inverseStrong = "Fills.Inverse-Strong"
        static let inverseWeak = "Fills.Inverse-Weak"
        static let inverseWeaker = "Fills.Inverse-Weaker"
        static let overaly = "Fills.Overaly"
        static let press = "Fills.Press"
        static let selected = "Fills.Selected"
        static let strong = "Fills.Strong"
        static let successStrong = "Fills.Success-Strong"
        static let successWeak = "Fills.Success-weak"
        static let warningStrong = "Fills.Warning-Strong"
        static let warningWeak = "Fills.Warning-Weak"
        static let weak = "Fills.Weak"
        static let weaker = "Fills.Weaker"
    }

    enum colorGradient {
        static let blur0 = "Gradient.Blur 0"
        static let blur100 = "Gradient.Blur 100"
    }

    enum colorIcons {
        static let disabled = "Icons.Disabled"
        static let error = "Icons.Error"
        static let information = "Icons.Information"
        static let inverse = "Icons.Inverse"
        static let inverseDisabled = "Icons.Inverse-Disabled"
        static let inverseStrong = "Icons.Inverse-Strong"
        static let inverseWeak = "Icons.Inverse-Weak"
        static let neutral = "Icons.Neutral"
        static let primaryBrand = "Icons.Primary Brand"
        static let secondaryBrand = "Icons.Secondary Brand"
        static let strong = "Icons.Strong"
        static let success = "Icons.Success"
        static let warning = "Icons.Warning"
        static let weak = "Icons.Weak"
    }

    enum colorShadow {
        static let surface = "Shadow.Surface"
    }

    enum colorStroke {
        static let brandStrong = "Stroke.Brand-Strong"
        static let brandWeak = "Stroke.Brand-Weak"
        static let brandWeaker = "Stroke.Brand-Weaker"
        static let disabled = "Stroke.Disabled"
        static let errorStrong = "Stroke.Error-Strong"
        static let errorWeak = "Stroke.Error-weak"
        static let focus = "Stroke.Focus"
        static let informationStrong = "Stroke.Information-Strong"
        static let informationWeak = "Stroke.Information-Weak"
        static let inverseDisabled = "Stroke.Inverse-Disabled"
        static let inverseStrong = "Stroke.Inverse-Strong"
        static let inverseWeak = "Stroke.Inverse-Weak"
        static let inverseWeaker = "Stroke.Inverse-Weaker"
        static let selected = "Stroke.Selected"
        static let strong = "Stroke.Strong"
        static let successStrong = "Stroke.Success-Strong"
        static let successWeak = "Stroke.Success-weak"
        static let warningStrong = "Stroke.Warning-Strong"
        static let warningWeak = "Stroke.Warning-Weak"
        static let weak = "Stroke.Weak"
        static let weaker = "Stroke.Weaker"
    }

    enum colorSurface {
        static let alternative = "Surface.Alternative"
        static let base = "Surface.Base"
        static let brand = "Surface.Brand"
        static let card = "Surface.Card"
        static let inverse = "Surface.Inverse"
        static let itemBackground = "Surface.Item-Background"
        static let overlay = "Surface.Overlay"
        static let raised = "Surface.Raised"
        static let secondaryBrand = "Surface.Secondary-Brand"
        static let sunken = "Surface.Sunken"
    }

    enum colorText {
        static let disabled = "Text.Disabled"
        static let error = "Text.Error"
        static let information = "Text.Information"
        static let inverseDisabled = "Text.Inverse-Disabled"
        static let inverseStrong = "Text.Inverse-Strong"
        static let inverseWeak = "Text.Inverse-Weak"
        static let mobily = "Text.Mobily"
        static let strong = "Text.Strong"
        static let subbrand1 = "Text.SubBrand 1"
        static let subbrand2 = "Text.SubBrand 2"
        static let subbrand3 = "Text.SubBrand 3"
        static let success = "Text.Success"
        static let warning = "Text.Warning"
        static let weak = "Text.Weak"
        static let weaker = "Text.Weaker"
    }

    // MARK: - Component Tokens (auto-generated from tokens/Components/Components.json)
    // When Figma updates a component property, re-export and run: npm run build:tokens

    enum compAccordion {
        static let cornerRadius: CGFloat = 8
        static let paddingHorizontal: CGFloat = 16
        static let paddingVertical: CGFloat = 16
        static let gap: CGFloat = 12
        static let borderWidth: CGFloat = 1
        static let bgColor = "Surface.Raised"
        static let borderColor = "Stroke.Weak"
    }

    enum compButton {
        static let cornerRadius: CGFloat = 999
        static let heightLarge: CGFloat = 56
        static let heightMedium: CGFloat = 48
        static let heightSmall: CGFloat = 40
        static let paddingHorizontal: CGFloat = 16
        static let borderWidth: CGFloat = 1
    }

    enum compChip {
        static let cornerRadius: CGFloat = 16
        static let paddingHorizontal: CGFloat = 16
        static let paddingVertical: CGFloat = 8
        static let gap: CGFloat = 8
        static let borderWidth: CGFloat = 1
    }

    enum compCard {
        static let cornerRadius: CGFloat = 16
        static let padding: CGFloat = 20
        static let borderWidth: CGFloat = 1
        static let gap: CGFloat = 12
    }

    enum compAlert {
        static let cornerRadius: CGFloat = 8
        static let paddingHorizontal: CGFloat = 16
        static let paddingVerticalSmall: CGFloat = 12
        static let paddingVerticalLarge: CGFloat = 16
        static let gap: CGFloat = 8
    }

    enum compTextInput {
        static let cornerRadius: CGFloat = 8
        static let height: CGFloat = 56
        static let paddingHorizontal: CGFloat = 16
        static let borderWidth: CGFloat = 1
        static let borderWidthFocus: CGFloat = 2
    }

    enum compToggle {
        static let trackWidth: CGFloat = 48
        static let trackHeight: CGFloat = 20
        static let cornerRadius: CGFloat = 999
    }

    enum compCheckbox {
        static let size: CGFloat = 20
        static let cornerRadius: CGFloat = 2
        static let borderWidth: CGFloat = 1.4
    }

    enum compRadioButton {
        static let size: CGFloat = 20
        static let borderWidth: CGFloat = 1.4
    }

    enum compTab {
        static let height: CGFloat = 48
        static let paddingHorizontal: CGFloat = 20
        static let indicatorHeight: CGFloat = 4
    }

    enum compProgressBar {
        static let height: CGFloat = 8
        static let cornerRadius: CGFloat = 999
    }

    enum compTooltip {
        static let cornerRadius: CGFloat = 8
        static let paddingHorizontal: CGFloat = 16
        static let paddingVertical: CGFloat = 12
    }

    enum compPromoCard {
        static let cornerRadius: CGFloat = 24
        static let padding: CGFloat = 20
        static let gap: CGFloat = 12
    }

    enum compDivider {
        static let height: CGFloat = 1
    }

    enum compSkeleton {
        static let cornerRadius: CGFloat = 8
    }

    enum compIcon {
        static let sizeSmall: CGFloat = 12
        static let sizeMedium: CGFloat = 14
        static let sizeLarge: CGFloat = 16
    }

}
