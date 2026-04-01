import Foundation

struct DSComponentCategory: Identifiable {
    let id = UUID()
    let name: String
    let icon: String
    let description: String
    let variants: [DSComponentVariant]
}

struct DSComponentVariant: Identifiable {
    let id = UUID()
    let name: String
    let kind: DSComponentKind
}

enum DSComponentKind {
    case accordion, alerts, buttonGroup, breadcrumbs, buttons, buttonIcon
    case chips, checkboxes, dataCard, loader, skeleton, numberedLine
    case numericalInput, pagination, radioButtons, progressBar
    case sectionList, infoList, slider, stepper, tags, tabs
    case toggle, tooltips, textInputs
    case promoCards, carouselNavigation
}

enum DSCatalog {
    static let categories: [DSComponentCategory] = [
        .init(name: "Accordion", icon: "rectangle.expand.vertical", description: "Collapsible content panels",
              variants: [.init(name: "Light + Dark Showcase", kind: .accordion)]),
        .init(name: "Alerts", icon: "exclamationmark.triangle.fill", description: "Feedback & status messages",
              variants: [.init(name: "Tone + Size", kind: .alerts)]),
        .init(name: "Button Group", icon: "rectangle.split.3x1.fill", description: "Segmented action groups",
              variants: [.init(name: "Horizontal + Vertical", kind: .buttonGroup)]),
        .init(name: "Breadcrumbs", icon: "arrow.triangle.branch", description: "Navigation trail",
              variants: [.init(name: "Default + Reached Limit", kind: .breadcrumbs)]),
        .init(name: "Buttons", icon: "hand.tap.fill", description: "Primary actions & CTAs",
              variants: [.init(name: "Type + Tone + State", kind: .buttons)]),
        .init(name: "Button Icon", icon: "square.fill", description: "Icon-only action triggers",
              variants: [.init(name: "Tone + State + Size", kind: .buttonIcon)]),
        .init(name: "Chips", icon: "tag.fill", description: "Selectable filter tokens",
              variants: [.init(name: "Tone + Icon", kind: .chips)]),
        .init(name: "Checkboxes", icon: "checkmark.square.fill", description: "Multi-select controls",
              variants: [.init(name: "State Matrix", kind: .checkboxes)]),
        .init(name: "Data", icon: "chart.bar.fill", description: "Charts & data visualization",
              variants: [.init(name: "Line / Bars / Doughnut", kind: .dataCard)]),
        .init(name: "Loader", icon: "arrow.2.circlepath", description: "Loading indicators",
              variants: [.init(name: "Circular Loader", kind: .loader)]),
        .init(name: "Loading Skeletons", icon: "rectangle.and.text.magnifyingglass", description: "Placeholder shimmer",
              variants: [.init(name: "Brand Skeleton", kind: .skeleton)]),
        .init(name: "Numbered Line", icon: "list.number", description: "Ordered step indicators",
              variants: [.init(name: "Small / Medium / Large", kind: .numberedLine)]),
        .init(name: "Numerical Inputs", icon: "number.square.fill", description: "OTP & number entry",
              variants: [.init(name: "OTP & States", kind: .numericalInput)]),
        .init(name: "Pagination", icon: "circle.dotted", description: "Page indicators & dots",
              variants: [.init(name: "2 / 3 / 4 / 5+", kind: .pagination)]),
        .init(name: "Radio Buttons", icon: "circle.inset.filled", description: "Single-select controls",
              variants: [.init(name: "State Matrix", kind: .radioButtons)]),
        .init(name: "Progress Bar", icon: "chart.bar.xaxis", description: "Determinate progress",
              variants: [.init(name: "Empty / Manual / Full", kind: .progressBar)]),
        .init(name: "Section List", icon: "list.bullet.rectangle.fill", description: "Grouped row selections",
              variants: [.init(name: "Tone + Types", kind: .sectionList)]),
        .init(name: "Info List", icon: "info.circle.fill", description: "Key-value display rows",
              variants: [.init(name: "Informative List", kind: .infoList)]),
        .init(name: "Slider", icon: "slider.horizontal.3", description: "Range value selectors",
              variants: [.init(name: "Single + Range", kind: .slider)]),
        .init(name: "Stepper", icon: "plus.forwardslash.minus", description: "Increment/decrement control",
              variants: [.init(name: "States + Sizes", kind: .stepper)]),
        .init(name: "Tags", icon: "capsule.fill", description: "Status & category labels",
              variants: [.init(name: "Weak + Strong", kind: .tags)]),
        .init(name: "Tabs", icon: "rectangle.topthird.inset.filled", description: "Content tab navigation",
              variants: [.init(name: "Sizes + Styles", kind: .tabs)]),
        .init(name: "Toggle", icon: "switch.2", description: "On/off switches",
              variants: [.init(name: "State + Size", kind: .toggle)]),
        .init(name: "Tooltips", icon: "text.bubble.fill", description: "Contextual hints",
              variants: [.init(name: "Positions", kind: .tooltips)]),
        .init(name: "Text Inputs", icon: "character.cursor.ibeam", description: "Form text fields",
              variants: [.init(name: "State Variants", kind: .textInputs)]),
        .init(name: "Promo Cards", icon: "creditcard.fill", description: "Promotional & plan cards",
              variants: [.init(name: "Promo + Plan + Styles", kind: .promoCards)]),
        .init(name: "Carousel Navigation", icon: "rectangle.split.1x2.fill", description: "Swipeable content carousels",
              variants: [.init(name: "Product + Promo + Services", kind: .carouselNavigation)])
    ]
}
