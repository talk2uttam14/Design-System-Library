import SwiftUI

struct DSTooltips: View {
    let theme: DSTheme
    @State private var visibleTip: String? = "topLeft"

    private let positions: [(id: String, label: String, alignment: Alignment, arrowEdge: Edge)] = [
        ("topLeft",     "Top Left",      .topLeading,    .bottom),
        ("topMiddle",   "Top Middle",    .top,           .bottom),
        ("topRight",    "Top Right",     .topTrailing,   .bottom),
        ("bottomLeft",  "Bottom Left",   .bottomLeading, .top),
        ("bottomMiddle","Bottom Middle", .bottom,        .top),
        ("bottomRight", "Bottom Right",  .bottomTrailing,.top),
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaceL) {

            // MARK: - Position

            VStack(alignment: .leading, spacing: theme.spaceXS) {
                Text("Position").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: theme.spaceL) {
                    ForEach(positions, id: \.id) { pos in
                        VStack(spacing: theme.spaceXS) {
                            tooltipBubble(title: "Title", subtitle: "Additional text", arrowEdge: pos.arrowEdge)
                                .onTapGesture { withAnimation { visibleTip = pos.id } }
                                .opacity(visibleTip == pos.id ? 1 : 0.5)
                                .scaleEffect(visibleTip == pos.id ? 1 : 0.95)

                            Text(pos.label)
                                .font(theme.fontXS)
                                .foregroundColor(theme.textWeaker)
                        }
                    }
                }
            }

            DSDivider(theme: theme)

            // MARK: - No Arrow

            VStack(alignment: .leading, spacing: theme.spaceXS) {
                Text("No Arrow").font(theme.fontXSBold).foregroundColor(theme.textWeak)
                HStack {
                    Spacer()
                    tooltipBubble(title: "Title", subtitle: "Additional text", arrowEdge: nil)
                    Spacer()
                }
            }

            DSDivider(theme: theme)

            // MARK: - Title / Description Variants

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("Title / Description").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                HStack(spacing: theme.spaceM) {
                    VStack(spacing: theme.spaceXS) {
                        tooltipBubble(title: nil, subtitle: "Description", arrowEdge: .bottom)
                        Text("Description").font(theme.fontXS).foregroundColor(theme.textWeaker)
                    }
                    VStack(spacing: theme.spaceXS) {
                        tooltipBubble(title: "Title", subtitle: "Additional text", arrowEdge: .bottom)
                        Text("Title + Description").font(theme.fontXS).foregroundColor(theme.textWeaker)
                    }
                }
            }

            DSDivider(theme: theme)

            // MARK: - Interactive Demo

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("Interactive").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                HStack(spacing: theme.spaceM) {
                    ForEach(["Top", "Bottom", "None"], id: \.self) { label in
                        Button {
                            withAnimation(.spring(response: 0.3)) {
                                visibleTip = label.lowercased()
                            }
                        } label: {
                            Text(label)
                                .font(theme.fontXSBold)
                                .padding(.horizontal, theme.spaceS)
                                .padding(.vertical, theme.spaceXS)
                                .foregroundColor(visibleTip == label.lowercased() ? theme.textInverseStrong : theme.textWeak)
                                .background(visibleTip == label.lowercased() ? theme.accent : theme.bgItemBackground)
                                .clipShape(Capsule())
                        }
                    }
                }

                HStack {
                    Spacer()
                    VStack(spacing: theme.space2XS) {
                        if visibleTip == "top" {
                            tooltipBubble(title: "Tooltip", subtitle: "Arrow pointing down", arrowEdge: .bottom)
                                .transition(.scale.combined(with: .opacity))
                        }

                        ZStack {
                            RoundedRectangle(cornerRadius: theme.radiusXS)
                                .fill(theme.fillBrandWeak)
                                .frame(width: 120, height: theme.buttonHeightLG)
                            Text("Hover target")
                                .font(theme.fontXS)
                                .foregroundColor(theme.accent)
                        }

                        if visibleTip == "bottom" {
                            tooltipBubble(title: "Tooltip", subtitle: "Arrow pointing up", arrowEdge: .top)
                                .transition(.scale.combined(with: .opacity))
                        }

                        if visibleTip == "none" {
                            tooltipBubble(title: "Tooltip", subtitle: "No arrow", arrowEdge: nil)
                                .transition(.scale.combined(with: .opacity))
                        }
                    }
                    Spacer()
                }
            }
        }
    }

    // MARK: - Tooltip Bubble Builder

    private func tooltipBubble(title: String?, subtitle: String?, arrowEdge: Edge?) -> some View {
        VStack(alignment: .leading, spacing: theme.space3XS) {
            if let title = title {
                Text(title).font(theme.fontXSBold)
            }
            if let subtitle = subtitle {
                Text(subtitle).font(theme.fontXS)
            }
        }
        .padding(.horizontal, theme.spaceS)
        .padding(.vertical, theme.spaceXS)
        .foregroundColor(theme.textInverseStrong)
        .background(theme.bgInverse)
        .clipShape(RoundedRectangle(cornerRadius: theme.radiusXS))
        .overlay(alignment: arrowAlignment(arrowEdge)) {
            if let edge = arrowEdge {
                arrowShape(edge: edge)
                    .fill(theme.bgInverse)
                    .frame(width: 10, height: 6)
                    .offset(arrowOffset(edge))
            }
        }
    }

    private func arrowAlignment(_ edge: Edge?) -> Alignment {
        guard let edge = edge else { return .center }
        switch edge {
        case .top:     return .top
        case .bottom:  return .bottom
        case .leading: return .leading
        case .trailing: return .trailing
        }
    }

    private func arrowOffset(_ edge: Edge) -> CGSize {
        switch edge {
        case .top:     return CGSize(width: 0, height: -5)
        case .bottom:  return CGSize(width: 0, height: 5)
        case .leading: return CGSize(width: -5, height: 0)
        case .trailing: return CGSize(width: 5, height: 0)
        }
    }

    private func arrowShape(edge: Edge) -> some Shape {
        TriangleArrow(pointingEdge: edge)
    }
}

struct TriangleArrow: Shape {
    let pointingEdge: Edge

    func path(in rect: CGRect) -> Path {
        var p = Path()
        switch pointingEdge {
        case .bottom:
            p.move(to: CGPoint(x: rect.midX, y: rect.maxY))
            p.addLine(to: CGPoint(x: rect.minX, y: rect.minY))
            p.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        case .top:
            p.move(to: CGPoint(x: rect.midX, y: rect.minY))
            p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
            p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        case .leading:
            p.move(to: CGPoint(x: rect.minX, y: rect.midY))
            p.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
            p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        case .trailing:
            p.move(to: CGPoint(x: rect.maxX, y: rect.midY))
            p.addLine(to: CGPoint(x: rect.minX, y: rect.minY))
            p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        }
        p.closeSubpath()
        return p
    }
}
