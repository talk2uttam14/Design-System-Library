import SwiftUI

struct DSTextInputs: View {
    let theme: DSTheme
    @State private var value = ""
    @State private var secure = true

    var body: some View {
        VStack(spacing: theme.spaceXS) {
            VStack(alignment: .leading, spacing: theme.space2XS) {
                Text("Label *")
                    .font(theme.fontXS)
                    .foregroundColor(theme.textWeak)
                HStack {
                    Image(systemName: "diamond")
                        .font(.system(size: theme.iconSizeSM))
                    if secure {
                        SecureField("Value", text: $value)
                    } else {
                        TextField("Value", text: $value)
                    }
                    Button(action: { secure.toggle() }) {
                        Image(systemName: secure ? "eye" : "eye.slash")
                            .font(.system(size: theme.iconSizeLG))
                    }
                }
                .font(theme.fontSM)
                .padding(theme.spaceS)
                .background(theme.bgCard)
                .foregroundColor(theme.textStrong)
                .overlay(
                    RoundedRectangle(cornerRadius: theme.radiusXS)
                        .stroke(theme.strokeWeak, lineWidth: theme.borderWidth)
                )
                .clipShape(RoundedRectangle(cornerRadius: theme.radiusXS))
                Text(value.isEmpty ? "Hint text" : "Looks good")
                    .font(theme.fontXS)
                    .foregroundColor(theme.textWeak)
            }
            TextField("Error", text: .constant("Value"))
                .font(theme.fontSM)
                .padding(theme.spaceS)
                .overlay(
                    RoundedRectangle(cornerRadius: theme.radiusXS)
                        .stroke(theme.error, lineWidth: theme.borderWidth)
                )
        }
    }
}
