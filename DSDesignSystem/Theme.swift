import SwiftUI
import UIKit

enum DSAppThemeMode: String, CaseIterable {
    case light, dark
    var label: String { rawValue.capitalized }
    var colorScheme: ColorScheme { self == .light ? .light : .dark }
}

struct DSTheme {
    let tokens: DesignTokens
    let mode: DSAppThemeMode

    private var pfx: String { mode == .light ? "Mapped/Light" : "Mapped/Dark" }

    private func c(_ semantic: String, _ fb: Color) -> Color {
        tokens.color("\(pfx).\(semantic)", fallback: fb)
    }

    // ──────────────────────────────────────────────
    // MARK: - Surface / Background
    // ──────────────────────────────────────────────
    var bgBase: Color            { c(DSVar.colorSurface.base, .clear) }
    var bgCard: Color            { c(DSVar.colorSurface.card, .clear) }
    var bgItemBackground: Color  { c(DSVar.colorSurface.itemBackground, .clear) }
    var bgRaised: Color          { c(DSVar.colorSurface.raised, .clear) }
    var bgOverlay: Color         { c(DSVar.colorSurface.overlay, .clear) }
    var bgSunken: Color          { c(DSVar.colorSurface.sunken, .clear) }
    var bgBrand: Color           { c(DSVar.colorSurface.brand, .blue) }
    var bgInverse: Color         { c(DSVar.colorSurface.inverse, .clear) }
    var bgSecondaryBrand: Color  { c(DSVar.colorSurface.secondaryBrand, .clear) }
    var bgAlternative: Color     { c(DSVar.colorSurface.alternative, .blue) }

    // ──────────────────────────────────────────────
    // MARK: - Text
    // ──────────────────────────────────────────────
    var textStrong: Color        { c(DSVar.colorText.strong, .primary) }
    var textWeak: Color          { c(DSVar.colorText.weak, .secondary) }
    var textWeaker: Color        { c(DSVar.colorText.weaker, .secondary) }
    var textMobily: Color        { c(DSVar.colorText.mobily, .blue) }
    var textDisabled: Color      { c(DSVar.colorText.disabled, .gray) }
    var textError: Color         { c(DSVar.colorText.error, .red) }
    var textWarning: Color       { c(DSVar.colorText.warning, .orange) }
    var textSuccess: Color       { c(DSVar.colorText.success, .green) }
    var textInformation: Color   { c(DSVar.colorText.information, .blue) }
    var textInverseStrong: Color { c(DSVar.colorText.inverseStrong, .white) }
    var textInverseWeak: Color   { c(DSVar.colorText.inverseWeak, .white.opacity(0.7)) }

    // ──────────────────────────────────────────────
    // MARK: - Stroke / Border
    // ──────────────────────────────────────────────
    var strokeStrong: Color      { c(DSVar.colorStroke.strong, .primary) }
    var strokeWeak: Color        { c(DSVar.colorStroke.weak, .gray.opacity(0.4)) }
    var strokeWeaker: Color      { c(DSVar.colorStroke.weaker, .gray.opacity(0.2)) }
    var strokeDisabled: Color    { c(DSVar.colorStroke.disabled, .gray.opacity(0.2)) }
    var strokeBrandStrong: Color { c(DSVar.colorStroke.brandStrong, .blue) }
    var strokeBrandWeak: Color   { c(DSVar.colorStroke.brandWeak, .blue.opacity(0.3)) }
    var strokeSelected: Color    { c(DSVar.colorStroke.selected, .blue) }
    var strokeFocus: Color       { c(DSVar.colorStroke.focus, .blue) }
    var strokeErrorStrong: Color { c(DSVar.colorStroke.errorStrong, .red) }
    var strokeInverseStrong: Color { c(DSVar.colorStroke.inverseStrong, .white.opacity(0.2)) }

    // ──────────────────────────────────────────────
    // MARK: - Icons
    // ──────────────────────────────────────────────
    var iconNeutral: Color       { c(DSVar.colorIcons.neutral, .gray) }
    var iconBrand: Color         { c(DSVar.colorIcons.primaryBrand, .blue) }
    var iconStrong: Color        { c(DSVar.colorIcons.strong, .primary) }
    var iconWeak: Color          { c(DSVar.colorIcons.weak, .secondary) }
    var iconInverse: Color       { c(DSVar.colorIcons.inverse, .white) }
    var iconError: Color         { c(DSVar.colorIcons.error, .red) }
    var iconWarning: Color       { c(DSVar.colorIcons.warning, .orange) }
    var iconSuccess: Color       { c(DSVar.colorIcons.success, .green) }
    var iconDisabled: Color      { c(DSVar.colorIcons.disabled, .gray.opacity(0.4)) }
    var iconInfo: Color          { c(DSVar.colorIcons.information, .blue) }

    // ──────────────────────────────────────────────
    // MARK: - Fills
    // ──────────────────────────────────────────────
    var fillStrong: Color        { c(DSVar.colorFills.strong, .primary) }
    var fillWeak: Color          { c(DSVar.colorFills.weak, .gray.opacity(0.4)) }
    var fillWeaker: Color        { c(DSVar.colorFills.weaker, .gray.opacity(0.2)) }
    var fillDisabled: Color      { c(DSVar.colorFills.disabled, .gray.opacity(0.2)) }
    var fillSelected: Color      { c(DSVar.colorFills.selected, .blue) }
    var fillBrandStrong: Color   { c(DSVar.colorFills.brandStrong, .blue) }
    var fillBrandWeak: Color     { c(DSVar.colorFills.brandWeak, .blue.opacity(0.2)) }
    var fillBrandWeaker: Color   { c(DSVar.colorFills.brandWeaker, .blue.opacity(0.1)) }
    var fillOverlay: Color       { c(DSVar.colorFills.overaly, .blue.opacity(0.1)) }
    var fillHover: Color         { c(DSVar.colorFills.hover, .blue.opacity(0.1)) }
    var fillInverseStrong: Color { c(DSVar.colorFills.inverseStrong, .white) }
    var fillInverseWeak: Color   { c(DSVar.colorFills.inverseWeak, .white.opacity(0.15)) }
    var fillErrorStrong: Color   { c(DSVar.colorFills.errorStrong, .red) }
    var fillErrorWeak: Color     { c(DSVar.colorFills.errorWeak, .red.opacity(0.15)) }
    var fillSuccessStrong: Color { c(DSVar.colorFills.successStrong, .green) }
    var fillSuccessWeak: Color   { c(DSVar.colorFills.successWeak, .green.opacity(0.15)) }
    var fillWarningStrong: Color { c(DSVar.colorFills.warningStrong, .orange) }
    var fillWarningWeak: Color   { c(DSVar.colorFills.warningWeak, .orange.opacity(0.15)) }
    var fillInfoStrong: Color    { c(DSVar.colorFills.informationStrong, .blue) }
    var fillInfoWeak: Color      { c(DSVar.colorFills.informationWeak, .blue.opacity(0.15)) }

    // ──────────────────────────────────────────────
    // MARK: - Buttons
    // ──────────────────────────────────────────────
    var buttonBrandStrong: Color   { c(DSVar.colorButtons.brandStrong, .blue) }
    var buttonBrandWeak: Color     { c(DSVar.colorButtons.brandWeak, .blue.opacity(0.2)) }
    var buttonPrimaryStrong: Color { c(DSVar.colorButtons.primaryStrong, .primary) }
    var buttonSelected: Color      { c(DSVar.colorButtons.selected, .blue) }
    var buttonDisabled: Color      { c(DSVar.colorButtons.disabled, .gray.opacity(0.2)) }
    var buttonInverseStrong: Color { c(DSVar.colorButtons.inverseStrong, .white) }

    // ──────────────────────────────────────────────
    // MARK: - Convenience Color Aliases
    // ──────────────────────────────────────────────
    var accent: Color      { fillBrandStrong }
    var accentWeak: Color   { fillBrandWeak }
    var success: Color      { fillSuccessStrong }
    var warning: Color      { fillWarningStrong }
    var error: Color        { fillErrorStrong }

    // ──────────────────────────────────────────────
    // MARK: - Spacing (from DSVar.spacing)
    // ──────────────────────────────────────────────
    var space3XS: CGFloat  { DSVar.spacing._3xs }
    var space2XS: CGFloat  { DSVar.spacing._2xs }
    var spaceXS: CGFloat   { DSVar.spacing.xs }
    var spaceS: CGFloat    { DSVar.spacing.s }
    var spaceM: CGFloat    { DSVar.spacing.m }
    var spaceL: CGFloat    { DSVar.spacing.l }
    var spaceXL: CGFloat   { DSVar.spacing.xl }
    var space2XL: CGFloat  { DSVar.spacing._2xl }
    var space3XL: CGFloat  { DSVar.spacing._3xl }

    // ──────────────────────────────────────────────
    // MARK: - Corner Radius (from DSVar.radius)
    // ──────────────────────────────────────────────
    var radius2XS: CGFloat { DSVar.radius._2xs }
    var radiusXS: CGFloat  { DSVar.radius.xs }
    var radiusS: CGFloat   { DSVar.radius.s }
    var radiusM: CGFloat   { DSVar.radius.m }
    var radiusL: CGFloat   { DSVar.radius.l }
    var radiusXL: CGFloat  { DSVar.radius.xl }
    var radius2XL: CGFloat { DSVar.radius._2xl }
    var radiusPill: CGFloat { DSVar.compButton.cornerRadius }

    // ──────────────────────────────────────────────
    // MARK: - Component Sizes (legacy aliases → now from component tokens)
    // ──────────────────────────────────────────────
    var buttonHeightLG: CGFloat  { DSVar.compButton.heightLarge }
    var buttonHeightMD: CGFloat  { DSVar.compButton.heightMedium }
    var buttonHeightSM: CGFloat  { DSVar.compButton.heightSmall }
    var inputHeight: CGFloat     { DSVar.compTextInput.height }
    var chipHeight: CGFloat      { DSVar.compChip.paddingVertical * 2 + DSVar.fontSize.xSmall }
    var iconSizeSM: CGFloat      { DSVar.compIcon.sizeSmall }
    var iconSizeMD: CGFloat      { DSVar.compIcon.sizeMedium }
    var iconSizeLG: CGFloat      { DSVar.compIcon.sizeLarge }
    var borderWidth: CGFloat     { DSVar.compButton.borderWidth }
    var borderWidthFocus: CGFloat { DSVar.compTextInput.borderWidthFocus }
    var dividerHeight: CGFloat   { DSVar.compDivider.height }

    // ──────────────────────────────────────────────
    // MARK: - Component-Specific Tokens (from Figma)
    // ──────────────────────────────────────────────

    // Accordion
    var accordionCornerRadius: CGFloat  { DSVar.compAccordion.cornerRadius }
    var accordionPaddingH: CGFloat      { DSVar.compAccordion.paddingHorizontal }
    var accordionPaddingV: CGFloat      { DSVar.compAccordion.paddingVertical }
    var accordionGap: CGFloat           { DSVar.compAccordion.gap }
    var accordionBorderWidth: CGFloat   { DSVar.compAccordion.borderWidth }
    var accordionBgColor: Color         { c(DSVar.compAccordion.bgColor, bgRaised) }
    var accordionBorderColor: Color     { c(DSVar.compAccordion.borderColor, strokeWeak) }

    // Button
    var buttonCornerRadius: CGFloat     { DSVar.compButton.cornerRadius }
    var buttonPaddingH: CGFloat         { DSVar.compButton.paddingHorizontal }
    var buttonBorderWidth: CGFloat      { DSVar.compButton.borderWidth }

    // Chip
    var chipCornerRadius: CGFloat       { DSVar.compChip.cornerRadius }
    var chipPaddingH: CGFloat           { DSVar.compChip.paddingHorizontal }
    var chipPaddingV: CGFloat           { DSVar.compChip.paddingVertical }
    var chipGap: CGFloat                { DSVar.compChip.gap }
    var chipBorderWidth: CGFloat        { DSVar.compChip.borderWidth }

    // Card
    var cardCornerRadius: CGFloat       { DSVar.compCard.cornerRadius }
    var cardPadding: CGFloat            { DSVar.compCard.padding }
    var cardBorderWidth: CGFloat        { DSVar.compCard.borderWidth }
    var cardGap: CGFloat                { DSVar.compCard.gap }

    // Alert
    var alertCornerRadius: CGFloat      { DSVar.compAlert.cornerRadius }
    var alertPaddingH: CGFloat          { DSVar.compAlert.paddingHorizontal }
    var alertPaddingVSmall: CGFloat     { DSVar.compAlert.paddingVerticalSmall }
    var alertPaddingVLarge: CGFloat     { DSVar.compAlert.paddingVerticalLarge }
    var alertGap: CGFloat               { DSVar.compAlert.gap }

    // TextInput
    var textInputCornerRadius: CGFloat  { DSVar.compTextInput.cornerRadius }
    var textInputHeight: CGFloat        { DSVar.compTextInput.height }
    var textInputPaddingH: CGFloat      { DSVar.compTextInput.paddingHorizontal }
    var textInputBorderWidth: CGFloat   { DSVar.compTextInput.borderWidth }
    var textInputBorderWidthFocus: CGFloat { DSVar.compTextInput.borderWidthFocus }

    // PromoCard
    var promoCardCornerRadius: CGFloat  { DSVar.compPromoCard.cornerRadius }
    var promoCardPadding: CGFloat       { DSVar.compPromoCard.padding }
    var promoCardGap: CGFloat           { DSVar.compPromoCard.gap }

    // Tooltip
    var tooltipCornerRadius: CGFloat    { DSVar.compTooltip.cornerRadius }
    var tooltipPaddingH: CGFloat        { DSVar.compTooltip.paddingHorizontal }
    var tooltipPaddingV: CGFloat        { DSVar.compTooltip.paddingVertical }

    // Checkbox
    var checkboxSize: CGFloat           { DSVar.compCheckbox.size }
    var checkboxCornerRadius: CGFloat   { DSVar.compCheckbox.cornerRadius }
    var checkboxBorderWidth: CGFloat    { DSVar.compCheckbox.borderWidth }

    // Skeleton
    var skeletonCornerRadius: CGFloat   { DSVar.compSkeleton.cornerRadius }

    // ProgressBar
    var progressBarHeight: CGFloat      { DSVar.compProgressBar.height }
    var progressBarCornerRadius: CGFloat { DSVar.compProgressBar.cornerRadius }

    // Tab
    var tabHeight: CGFloat              { DSVar.compTab.height }
    var tabPaddingH: CGFloat            { DSVar.compTab.paddingHorizontal }
    var tabIndicatorHeight: CGFloat     { DSVar.compTab.indicatorHeight }

    // ──────────────────────────────────────────────
    // MARK: - Typography
    // ──────────────────────────────────────────────
    var fontSizeDisplay1: CGFloat { DSVar.fontSize.display1 }
    var fontSizeH1: CGFloat   { DSVar.fontSize.heading1 }
    var fontSizeH2: CGFloat   { DSVar.fontSize.heading2 }
    var fontSizeH3: CGFloat   { DSVar.fontSize.heading3 }
    var fontSizeH4: CGFloat   { DSVar.fontSize.heading4 }
    var fontSizeXL: CGFloat   { DSVar.fontSize.xLarge }
    var fontSizeLG: CGFloat   { DSVar.fontSize.large }
    var fontSizeMD: CGFloat   { DSVar.fontSize.medium }
    var fontSizeSM: CGFloat   { DSVar.fontSize.small }
    var fontSizeXS: CGFloat   { DSVar.fontSize.xSmall }

    // Prebuilt Font values (system font; change fontFamily in tokens for custom)
    var fontDisplay1: Font  { .system(size: fontSizeDisplay1, weight: .bold) }
    var fontH1: Font        { .system(size: fontSizeH1, weight: .bold) }
    var fontH2: Font        { .system(size: fontSizeH2, weight: .bold) }
    var fontH3: Font        { .system(size: fontSizeH3, weight: .bold) }
    var fontH4: Font        { .system(size: fontSizeH4, weight: .semibold) }
    var fontXL: Font        { .system(size: fontSizeXL, weight: .regular) }
    var fontXLBold: Font    { .system(size: fontSizeXL, weight: .bold) }
    var fontLG: Font        { .system(size: fontSizeLG, weight: .regular) }
    var fontLGBold: Font    { .system(size: fontSizeLG, weight: .semibold) }
    var fontMD: Font        { .system(size: fontSizeMD, weight: .regular) }
    var fontMDBold: Font    { .system(size: fontSizeMD, weight: .semibold) }
    var fontSM: Font        { .system(size: fontSizeSM, weight: .regular) }
    var fontSMBold: Font    { .system(size: fontSizeSM, weight: .semibold) }
    var fontXS: Font        { .system(size: fontSizeXS, weight: .regular) }
    var fontXSBold: Font    { .system(size: fontSizeXS, weight: .semibold) }

    // Grid
    var gridGutter: CGFloat { DSVar.grid.gutter }
    var gridMargin: CGFloat { DSVar.grid.margin }

    var isDark: Bool { mode == .dark }
}
