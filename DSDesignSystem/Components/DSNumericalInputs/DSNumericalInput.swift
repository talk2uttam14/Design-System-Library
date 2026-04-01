import SwiftUI

struct DSNumericalInput: View {
    let theme: DSTheme
    @State private var code4 = ["", "", "", ""]
    @State private var code5 = ["", "", "", "", ""]
    @State private var code6 = ["", "", "", "", "", ""]
    @State private var filledCode = ["3", "8", "2", "7"]
    @State private var focusedField: String?

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaceL) {

            // MARK: - Types

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("Types").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                otpRow(code: $code4, count: 4, label: "4 Inputs", style: .outlined)
                otpRow(code: $code5, count: 5, label: "5 Inputs", style: .outlined)
                otpRow(code: $code6, count: 6, label: "6 Inputs", style: .outlined)
            }

            DSDivider(theme: theme)

            // MARK: - Filled

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("Filled").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                VStack(spacing: theme.spaceXS) {
                    HStack(spacing: theme.spaceXS) {
                        ForEach(0..<4, id: \.self) { _ in
                            RoundedRectangle(cornerRadius: theme.radiusXS)
                                .fill(theme.fillWeaker)
                                .frame(height: theme.inputHeight)
                        }
                    }
                    helperText("You can request a new code in 01:00 minutes")
                    Text("Empty").font(theme.fontXS).foregroundColor(theme.textWeaker).frame(maxWidth: .infinity)
                }

                otpRow(code: $filledCode, count: 4, label: "Filled", style: .filled)
            }

            DSDivider(theme: theme)

            // MARK: - States

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("States").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                stateRow(label: "Default", borderColor: theme.strokeWeak)
                stateRow(label: "Focus", borderColor: theme.strokeFocus)
                stateRow(label: "Error", borderColor: theme.error)
                stateRow(label: "Disabled", borderColor: theme.strokeDisabled, isDisabled: true)
            }
        }
    }

    // MARK: - OTP Row

    private enum OTPStyle { case outlined, filled }

    private func otpRow(code: Binding<[String]>, count: Int, label: String, style: OTPStyle) -> some View {
        VStack(spacing: theme.spaceXS) {
            HStack(spacing: theme.spaceXS) {
                ForEach(0..<count, id: \.self) { idx in
                    TextField("0", text: Binding(
                        get: { code.wrappedValue[idx] },
                        set: { code.wrappedValue[idx] = String($0.prefix(1)).filter(\.isNumber) }
                    ))
                    .multilineTextAlignment(.center)
                    .keyboardType(.numberPad)
                    .font(theme.fontMDBold)
                    .frame(height: theme.inputHeight)
                    .background(style == .filled ? theme.fillWeaker : theme.bgCard)
                    .foregroundColor(theme.textStrong)
                    .overlay(
                        RoundedRectangle(cornerRadius: theme.radiusXS)
                            .stroke(style == .outlined ? theme.strokeWeak : .clear, lineWidth: theme.borderWidth)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: theme.radiusXS))
                }
            }
            helperText("You can request a new code in 01:00 minutes")
            Text(label).font(theme.fontXS).foregroundColor(theme.textWeaker).frame(maxWidth: .infinity)
        }
    }

    private func stateRow(label: String, borderColor: Color, isDisabled: Bool = false) -> some View {
        VStack(spacing: theme.spaceXS) {
            HStack(spacing: theme.spaceXS) {
                ForEach(0..<4, id: \.self) { _ in
                    ZStack {
                        RoundedRectangle(cornerRadius: theme.radiusXS)
                            .fill(theme.bgCard)
                            .frame(height: theme.inputHeight)
                        RoundedRectangle(cornerRadius: theme.radiusXS)
                            .stroke(borderColor, lineWidth: label == "Focus" ? theme.borderWidthFocus : theme.borderWidth)
                            .frame(height: theme.inputHeight)
                        Text("0")
                            .font(theme.fontMDBold)
                            .foregroundColor(isDisabled ? theme.textDisabled : theme.textWeaker)
                    }
                }
            }
            .opacity(isDisabled ? 0.5 : 1)
            Text(label).font(theme.fontXS).foregroundColor(theme.textWeaker).frame(maxWidth: .infinity)
        }
    }

    private func helperText(_ text: String) -> some View {
        Text(text)
            .font(theme.fontXS)
            .foregroundColor(theme.textWeaker)
            .frame(maxWidth: .infinity)
    }
}
