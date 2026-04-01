import SwiftUI

struct DSBreadcrumbsView: View {
    let theme: DSTheme

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaceM) {
            Text("State").font(theme.fontXS).foregroundColor(theme.textWeak)
            DSBreadcrumbs(items: ["Level", "Level", "Level", "Level"], theme: theme)
            DSBreadcrumbs(items: ["Level", "Level", "...", "Level"], theme: theme)
        }
    }
}
