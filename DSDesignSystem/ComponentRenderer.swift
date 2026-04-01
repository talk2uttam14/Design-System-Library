import SwiftUI

struct DSComponentRenderer: View {
    let variant: DSComponentVariant
    let theme: DSTheme

    var body: some View {
        switch variant.kind {
        case .accordion:      DSAccordion(theme: theme)
        case .alerts:         DSAlerts(theme: theme)
        case .buttonGroup:    DSButtonGroupView(theme: theme)
        case .breadcrumbs:    DSBreadcrumbsView(theme: theme)
        case .buttons:        DSButtons(theme: theme)
        case .buttonIcon:     DSIconButtons(theme: theme)
        case .chips:          DSChips(theme: theme)
        case .checkboxes:     DSCheckboxes(theme: theme)
        case .dataCard:       DSDataCard(theme: theme)
        case .loader:         DSLoader(theme: theme)
        case .skeleton:       DSSkeleton(theme: theme)
        case .numberedLine:   DSNumberedLine(theme: theme)
        case .numericalInput: DSNumericalInput(theme: theme)
        case .pagination:     DSPagination(theme: theme)
        case .radioButtons:   DSRadioButtons(theme: theme)
        case .progressBar:    DSProgressBar(theme: theme)
        case .sectionList:    DSSectionList(theme: theme)
        case .infoList:       DSInfoList(theme: theme)
        case .slider:         DSSlider(theme: theme)
        case .stepper:        DSStepper(theme: theme)
        case .tags:           DSTags(theme: theme)
        case .tabs:           DSTabs(theme: theme)
        case .toggle:         DSToggle(theme: theme)
        case .tooltips:       DSTooltips(theme: theme)
        case .textInputs:     DSTextInputs(theme: theme)
        case .promoCards:     DSPromoCards(theme: theme)
        case .carouselNavigation: DSCarouselNavigationView(theme: theme)
        }
    }
}
