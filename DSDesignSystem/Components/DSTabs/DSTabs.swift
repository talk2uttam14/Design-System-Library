import SwiftUI

struct DSTabs: View {
    let theme: DSTheme
    @State private var selectedPill = 1
    @State private var selectedLargePill = 1
    @State private var selectedSmallPill = 1
    @State private var selectedRect = 1
    @State private var selectedUnderline = 1

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaceL) {

            // MARK: - Size

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("Size").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                VStack(spacing: theme.spaceXS) {
                    pillTabs(selected: $selectedLargePill, fontSize: theme.fontSMBold, paddingH: theme.spaceM, paddingV: theme.spaceS)
                    Text("Large").font(theme.fontXS).foregroundColor(theme.textWeaker).frame(maxWidth: .infinity)
                }

                VStack(spacing: theme.spaceXS) {
                    pillTabs(selected: $selectedSmallPill, fontSize: theme.fontXSBold, paddingH: theme.spaceS, paddingV: theme.spaceXS)
                    Text("Small").font(theme.fontXS).foregroundColor(theme.textWeaker).frame(maxWidth: .infinity)
                }
            }

            DSDivider(theme: theme)

            // MARK: - Rectangle Style

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("Rectangle style").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                HStack(spacing: 0) {
                    ForEach(0..<3, id: \.self) { i in
                        let isActive = selectedRect == i
                        Button {
                            withAnimation(.easeInOut(duration: 0.2)) { selectedRect = i }
                        } label: {
                            HStack(spacing: theme.space2XS) {
                                if i == 0 {
                                    Circle()
                                        .fill(isActive ? theme.success : theme.textWeaker)
                                        .frame(width: theme.space2XS + 2, height: theme.space2XS + 2)
                                }
                                Text("Label")
                                    .font(theme.fontXSBold)
                            }
                            .foregroundColor(isActive ? theme.accent : theme.textWeak)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, theme.spaceS)
                            .background(isActive ? theme.fillBrandWeak : theme.bgItemBackground)
                        }
                        .buttonStyle(PlainButtonStyle())

                        if i < 2 {
                            Rectangle()
                                .fill(theme.strokeWeaker)
                                .frame(width: theme.borderWidth)
                        }
                    }
                }
                .overlay(
                    RoundedRectangle(cornerRadius: theme.radiusXS)
                        .stroke(theme.strokeWeak, lineWidth: theme.borderWidth)
                )
                .clipShape(RoundedRectangle(cornerRadius: theme.radiusXS))
            }

            DSDivider(theme: theme)

            // MARK: - Underline Style

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("Underline style").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                HStack(spacing: theme.spaceM) {
                    ForEach(0..<3, id: \.self) { i in
                        Button {
                            withAnimation(.easeInOut(duration: 0.2)) { selectedUnderline = i }
                        } label: {
                            VStack(spacing: theme.space2XS) {
                                Text("Label")
                                    .font(theme.fontSMBold)
                                    .foregroundColor(selectedUnderline == i ? theme.textStrong : theme.textWeak)
                                Rectangle()
                                    .fill(selectedUnderline == i ? theme.accent : Color.clear)
                                    .frame(height: theme.space3XS)
                                    .animation(.easeInOut(duration: 0.2), value: selectedUnderline)
                            }
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
            }
        }
    }

    private func pillTabs(selected: Binding<Int>, fontSize: Font, paddingH: CGFloat, paddingV: CGFloat) -> some View {
        HStack(spacing: theme.space2XS) {
            ForEach(0..<3, id: \.self) { i in
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) { selected.wrappedValue = i }
                } label: {
                    Text("Label")
                        .font(fontSize)
                        .padding(.horizontal, paddingH)
                        .padding(.vertical, paddingV)
                        .foregroundColor(selected.wrappedValue == i ? theme.accent : theme.textWeak)
                        .background(selected.wrappedValue == i ? theme.fillBrandWeak : theme.bgItemBackground)
                        .clipShape(Capsule())
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
        .padding(theme.space3XS)
        .background(theme.bgItemBackground)
        .clipShape(Capsule())
    }
}
