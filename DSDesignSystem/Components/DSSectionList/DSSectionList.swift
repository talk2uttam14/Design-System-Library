import SwiftUI

struct DSSectionList: View {
    let theme: DSTheme
    @State private var selected = Set<Int>()

    var body: some View {
        VStack(spacing: theme.space2XS) {
            ForEach(0..<6, id: \.self) { idx in
                HStack {
                    Image(systemName: "diamond")
                        .font(.system(size: theme.iconSizeSM))
                    Text("Label").font(theme.fontSM)
                    Spacer()
                    Text("+12.50").font(theme.fontXS)
                    Image(systemName: selected.contains(idx) ? "checkmark.circle.fill" : "circle")
                        .font(.system(size: theme.iconSizeLG))
                        .onTapGesture {
                            if selected.contains(idx) { selected.remove(idx) } else { selected.insert(idx) }
                        }
                }
                .padding(theme.spaceXS)
                .background(theme.bgCard)
                .foregroundColor(theme.textStrong)
                .clipShape(RoundedRectangle(cornerRadius: theme.radiusXS))
            }
        }
    }
}
