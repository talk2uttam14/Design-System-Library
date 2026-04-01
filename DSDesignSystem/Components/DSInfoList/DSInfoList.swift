import SwiftUI

struct DSInfoList: View {
    let theme: DSTheme

    var body: some View {
        VStack(spacing: theme.spaceXS) {
            ForEach(0..<4, id: \.self) { _ in
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: theme.space2XS) {
                        Text("Free Subscriptions").font(theme.fontSMBold)
                        Text("Enjoy free lifestyle apps included with your subscription!")
                            .font(theme.fontXS).foregroundColor(theme.textWeak)
                    }
                    Spacer()
                    Text("SAR 0.00").font(theme.fontXSBold)
                }
                .padding(theme.spaceXS)
                .background(theme.bgCard)
                .foregroundColor(theme.textStrong)
                .clipShape(RoundedRectangle(cornerRadius: theme.radiusXS))
            }
        }
    }
}
