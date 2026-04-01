import SwiftUI

struct DSSlider: View {
    let theme: DSTheme
    @State private var values: [Double] = [0, 25, 50, 75, 100]
    @State private var lower: Double = 25
    @State private var upper: Double = 75

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaceL) {

            // MARK: - Single Sliders

            VStack(alignment: .leading, spacing: theme.spaceXS) {
                Text("Single").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                ForEach(0..<5, id: \.self) { idx in
                    sliderRow(value: $values[idx], label: "Label")
                }
            }

            DSDivider(theme: theme)

            // MARK: - Range Slider

            VStack(alignment: .leading, spacing: theme.spaceXS) {
                Text("Range").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                VStack(spacing: theme.space2XS) {
                    HStack {
                        Text("Label").font(theme.fontSMBold).foregroundColor(theme.textStrong)
                        Spacer()
                        HStack(spacing: theme.space3XS) {
                            Image(systemName: "arrow.up.right")
                                .font(.system(size: theme.fontSizeXS))
                                .foregroundColor(theme.accent)
                            Text("\(Int(lower)) - \(Int(upper))")
                                .font(theme.fontSMBold)
                                .foregroundColor(theme.textStrong)
                        }
                    }

                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            Capsule()
                                .fill(theme.fillWeaker)
                                .frame(height: 4)

                            let w = geo.size.width
                            let lx = CGFloat(lower / 100) * w
                            let ux = CGFloat(upper / 100) * w

                            Capsule()
                                .fill(theme.accent)
                                .frame(width: ux - lx, height: 4)
                                .offset(x: lx)

                            Circle()
                                .fill(Color.white)
                                .frame(width: theme.iconSizeMD, height: theme.iconSizeMD)
                                .shadow(color: theme.fillStrong.opacity(0.15), radius: 3, y: 1)
                                .offset(x: lx - theme.iconSizeMD / 2)
                                .gesture(DragGesture().onChanged { v in
                                    let pct = max(0, min(Double(v.location.x / w) * 100, upper - 1))
                                    lower = pct
                                })

                            Circle()
                                .fill(Color.white)
                                .frame(width: theme.iconSizeMD, height: theme.iconSizeMD)
                                .shadow(color: theme.fillStrong.opacity(0.15), radius: 3, y: 1)
                                .offset(x: ux - theme.iconSizeMD / 2)
                                .gesture(DragGesture().onChanged { v in
                                    let pct = max(lower + 1, min(Double(v.location.x / w) * 100, 100))
                                    upper = pct
                                })
                        }
                    }
                    .frame(height: theme.iconSizeMD)

                    HStack {
                        HStack(spacing: theme.space3XS) {
                            Image(systemName: "arrow.down")
                                .font(.system(size: theme.fontSizeXS - 2))
                                .foregroundColor(theme.accent)
                            Text("Min Val.")
                                .font(theme.fontXS)
                                .foregroundColor(theme.textWeaker)
                        }
                        Spacer()
                        HStack(spacing: theme.space3XS) {
                            Image(systemName: "arrow.up")
                                .font(.system(size: theme.fontSizeXS - 2))
                                .foregroundColor(theme.accent)
                            Text("Max Val.")
                                .font(theme.fontXS)
                                .foregroundColor(theme.textWeaker)
                        }
                    }

                    Text("\(Int(lower))-\(Int(upper))")
                        .font(theme.fontXS)
                        .foregroundColor(theme.textWeaker)
                        .frame(maxWidth: .infinity)
                }
                .padding(theme.spaceS)
                .background(theme.bgCard)
                .clipShape(RoundedRectangle(cornerRadius: theme.radiusXS))
            }
        }
    }

    private func sliderRow(value: Binding<Double>, label: String) -> some View {
        VStack(spacing: theme.space2XS) {
            HStack {
                Text(label).font(theme.fontSMBold).foregroundColor(theme.textStrong)
                Spacer()
                HStack(spacing: theme.space3XS) {
                    Image(systemName: "arrow.up.right")
                        .font(.system(size: theme.fontSizeXS))
                        .foregroundColor(theme.accent)
                    Text("\(Int(value.wrappedValue))")
                        .font(theme.fontSMBold)
                        .foregroundColor(theme.textStrong)
                }
            }

            Slider(value: value, in: 0...100)
                .tint(theme.accent)

            HStack {
                HStack(spacing: theme.space3XS) {
                    Image(systemName: "arrow.down")
                        .font(.system(size: theme.fontSizeXS - 2))
                        .foregroundColor(theme.accent)
                    Text("Min Val.")
                        .font(theme.fontXS)
                        .foregroundColor(theme.textWeaker)
                }
                Spacer()
                HStack(spacing: theme.space3XS) {
                    Image(systemName: "arrow.up")
                        .font(.system(size: theme.fontSizeXS - 2))
                        .foregroundColor(theme.accent)
                    Text("Max Val.")
                        .font(theme.fontXS)
                        .foregroundColor(theme.textWeaker)
                }
            }

            Text("\(Int(value.wrappedValue))")
                .font(theme.fontXS)
                .foregroundColor(theme.textWeaker)
                .frame(maxWidth: .infinity)
        }
        .padding(theme.spaceS)
        .background(theme.bgCard)
        .clipShape(RoundedRectangle(cornerRadius: theme.radiusXS))
    }
}
