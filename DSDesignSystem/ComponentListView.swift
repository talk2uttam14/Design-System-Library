import SwiftUI

struct DSComponentListView: View {
    let category: DSComponentCategory
    let theme: DSTheme
    @State private var mode: DSAppThemeMode = .light

    private var currentTheme: DSTheme {
        DSTheme(tokens: theme.tokens, mode: mode)
    }

    var body: some View {
        ScrollView {
            LazyVStack(spacing: currentTheme.spaceM) {
                ForEach(category.variants) { variant in
                    cardView(variant: variant)
                }
            }
            .padding(currentTheme.spaceL)
        }
        .background(currentTheme.bgBase.ignoresSafeArea())
        .navigationTitle(category.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(mode == .light ? "Dark Mode" : "Light Mode") {
                    mode = (mode == .light) ? .dark : .light
                }
                .foregroundColor(currentTheme.textMobily)
            }
        }
        .preferredColorScheme(mode.colorScheme)
    }

    private func cardView(variant: DSComponentVariant) -> some View {
        VStack(alignment: .leading, spacing: currentTheme.spaceXS) {
            Text(variant.name)
                .font(currentTheme.fontSMBold)
                .foregroundColor(currentTheme.textStrong)
            DSComponentRenderer(variant: variant, theme: currentTheme)
        }
        .padding(currentTheme.spaceM)
        .background(currentTheme.bgCard)
        .clipShape(RoundedRectangle(cornerRadius: currentTheme.radiusXS))
    }
}
