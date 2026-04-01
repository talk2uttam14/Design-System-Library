import SwiftUI

@main
struct DSDesignSystemApp: App {
    var body: some Scene {
        WindowGroup {
            DSHomeView(viewModel: DSHomeViewModel())
        }
    }
}
