import SwiftUI

struct DSButtonGroupView: View {
    let theme: DSTheme
    @State private var selectedH = 0
    @State private var selectedV = 0
    @State private var selectedSizeLG = 1
    @State private var selectedSizeMD = 1
    @State private var selectedSizeSM = 1

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaceL) {

            // MARK: - Layout

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("Layout").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                VStack(alignment: .leading, spacing: theme.spaceXS) {
                    DSButtonGroup(items: ["Label", "Label", "Label"], selectedIndex: $selectedH, horizontal: true, theme: theme)
                    Text("Horizontal").font(theme.fontXS).foregroundColor(theme.textWeaker).frame(maxWidth: .infinity)
                }

                VStack(alignment: .leading, spacing: theme.spaceXS) {
                    DSButtonGroup(items: ["Label", "Label", "Label"], selectedIndex: $selectedV, horizontal: false, theme: theme)
                    Text("Vertical").font(theme.fontXS).foregroundColor(theme.textWeaker).frame(maxWidth: .infinity)
                }
            }

            DSDivider(theme: theme)

            // MARK: - Size

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("Size").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                sizeRow(label: "Large", size: .large, selected: $selectedSizeLG)
                sizeRow(label: "Medium", size: .medium, selected: $selectedSizeMD)
                sizeRow(label: "Small", size: .small, selected: $selectedSizeSM)
            }
        }
    }

    private func sizeRow(label: String, size: DSControlSize, selected: Binding<Int>) -> some View {
        VStack(spacing: theme.spaceXS) {
            HStack(spacing: theme.spaceXS) {
                ForEach(0..<3, id: \.self) { idx in
                    DSButton(title: "Label", variant: idx == selected.wrappedValue ? .primary : .secondary, tone: .brand, size: size, state: .default, theme: theme)
                        .onTapGesture {
                            withAnimation(.easeInOut(duration: 0.2)) { selected.wrappedValue = idx }
                        }
                }
            }
            Text(label).font(theme.fontXS).foregroundColor(theme.textWeaker)
        }
    }
}
