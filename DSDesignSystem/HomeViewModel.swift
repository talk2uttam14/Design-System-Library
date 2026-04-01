import SwiftUI

final class DSHomeViewModel: ObservableObject {
    private let tokens: DesignTokens
    @Published var mode: DSAppThemeMode = .light
    @Published var searchText: String = ""

    var theme: DSTheme { DSTheme(tokens: tokens, mode: mode) }
    let allCategories: [DSComponentCategory]

    var categories: [DSComponentCategory] {
        guard !searchText.isEmpty else { return allCategories }
        return allCategories.filter {
            $0.name.localizedCaseInsensitiveContains(searchText) ||
            $0.description.localizedCaseInsensitiveContains(searchText)
        }
    }

    init() {
        self.tokens = DesignTokens.loadFromBundle()
        self.allCategories = DSCatalog.categories
    }
}
