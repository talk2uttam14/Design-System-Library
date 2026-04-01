import SwiftUI

struct DSAlerts: View {
    let theme: DSTheme
    private let tones: [DSAlertTone] = [.brand, .success, .warning, .error, .information, .neutral]

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaceS) {
            Text("Tone").font(theme.fontXS).foregroundColor(theme.textWeak)
            ForEach(tones, id: \.self) { tone in
                DSAlertView(tone: tone, size: .small, message: "Unlimited Data (Local) included in plan", theme: theme)
            }
        }
    }
}
