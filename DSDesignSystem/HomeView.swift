import SwiftUI

struct DSHomeView: View {
    @StateObject var viewModel: DSHomeViewModel

    private var t: DSTheme { viewModel.theme }
    private let columns = [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)]

    var body: some View {
        NavigationView {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    heroHeader
                    searchBar
                    componentGrid
                    footerBadge
                }
            }
            .background(t.bgBase.ignoresSafeArea())
            .navigationBarHidden(true)
            .preferredColorScheme(viewModel.mode.colorScheme)
        }
        .navigationViewStyle(.stack)
    }

    // MARK: - Hero

    private var heroHeader: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: [t.bgBrand, t.bgBrand.opacity(0.85), t.bgBase],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .frame(height: 220)

            VStack(alignment: .leading, spacing: t.spaceXS) {
                HStack {
                    Spacer()
                    themeToggle
                }

                Spacer()

                HStack(spacing: t.spaceXS) {
                    Image(systemName: "paintbrush.pointed.fill")
                        .font(.system(size: t.fontSizeH3))
                        .foregroundColor(.white.opacity(0.9))
                    Text("DS")
                        .font(.system(size: t.fontSizeH2, weight: .heavy, design: .rounded))
                        .foregroundColor(.white)
                }

                Text("Design System")
                    .font(.system(size: t.fontSizeH4, weight: .bold, design: .rounded))
                    .foregroundColor(.white.opacity(0.95))

                Text("\(viewModel.allCategories.count) Components")
                    .font(.system(size: t.fontSizeSM, weight: .medium))
                    .foregroundColor(.white.opacity(0.7))
                    .padding(.horizontal, t.spaceS)
                    .padding(.vertical, t.space2XS)
                    .background(Color.white.opacity(0.15))
                    .clipShape(Capsule())
            }
            .padding(.horizontal, t.spaceXL)
            .padding(.bottom, t.spaceXL)
            .padding(.top, t.space3XL)
        }
        .clipShape(RoundedCornerShape(radius: t.radiusM, corners: [.bottomLeft, .bottomRight]))
    }

    // MARK: - Theme Toggle

    private var themeToggle: some View {
        Button {
            withAnimation(.easeInOut(duration: 0.3)) {
                viewModel.mode = viewModel.mode == .light ? .dark : .light
            }
        } label: {
            HStack(spacing: t.space2XS) {
                Image(systemName: viewModel.mode == .light ? "moon.fill" : "sun.max.fill")
                    .font(.system(size: t.fontSizeXS, weight: .semibold))
                Text(viewModel.mode == .light ? "Dark" : "Light")
                    .font(.system(size: t.fontSizeXS, weight: .semibold))
            }
            .foregroundColor(.white)
            .padding(.horizontal, t.spaceS)
            .padding(.vertical, t.spaceXS)
            .background(Color.white.opacity(0.2))
            .clipShape(Capsule())
        }
    }

    // MARK: - Search

    private var searchBar: some View {
        HStack(spacing: t.spaceXS) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: t.fontSizeSM))
                .foregroundColor(t.iconNeutral)
            TextField("Search components...", text: $viewModel.searchText)
                .font(.system(size: t.fontSizeSM))
                .foregroundColor(t.textStrong)
            if !viewModel.searchText.isEmpty {
                Button { viewModel.searchText = "" } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: t.fontSizeSM))
                        .foregroundColor(t.iconNeutral)
                }
            }
        }
        .padding(.horizontal, t.spaceM)
        .padding(.vertical, t.spaceS)
        .background(t.bgCard)
        .overlay(
            RoundedRectangle(cornerRadius: t.radiusXS)
                .stroke(t.strokeWeak, lineWidth: t.borderWidth)
        )
        .clipShape(RoundedRectangle(cornerRadius: t.radiusXS))
        .padding(.horizontal, t.spaceM)
        .padding(.top, -t.spaceL)
        .shadow(color: t.fillStrong.opacity(0.06), radius: 8, y: 4)
    }

    // MARK: - Grid

    private var componentGrid: some View {
        LazyVGrid(columns: columns, spacing: t.spaceS) {
            ForEach(viewModel.categories) { category in
                NavigationLink(destination: DSComponentListView(category: category, theme: t)) {
                    componentCard(category)
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
        .padding(.horizontal, t.spaceM)
        .padding(.top, t.spaceL)
        .padding(.bottom, t.spaceM)
    }

    private func componentCard(_ cat: DSComponentCategory) -> some View {
        VStack(alignment: .leading, spacing: t.spaceXS) {
            HStack {
                ZStack {
                    RoundedRectangle(cornerRadius: t.radiusXS)
                        .fill(t.fillBrandWeak)
                        .frame(width: t.buttonHeightMD, height: t.buttonHeightMD)
                    Image(systemName: cat.icon)
                        .font(.system(size: t.fontSizeLG, weight: .semibold))
                        .foregroundColor(t.accent)
                }
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.system(size: t.fontSizeXS, weight: .semibold))
                    .foregroundColor(t.iconNeutral)
            }

            Text(cat.name)
                .font(.system(size: t.fontSizeSM, weight: .bold))
                .foregroundColor(t.textStrong)
                .lineLimit(1)

            Text(cat.description)
                .font(.system(size: t.fontSizeXS))
                .foregroundColor(t.textWeak)
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)

            HStack(spacing: t.space2XS) {
                Text("\(cat.variants.count)")
                    .font(.system(size: t.fontSizeXS, weight: .bold))
                    .foregroundColor(t.accent)
                Text(cat.variants.count == 1 ? "variant" : "variants")
                    .font(.system(size: t.fontSizeXS))
                    .foregroundColor(t.textWeaker)
            }
        }
        .padding(t.spaceM)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(t.bgCard)
        .overlay(
            RoundedRectangle(cornerRadius: t.radiusS)
                .stroke(t.strokeWeak.opacity(0.5), lineWidth: t.borderWidth)
        )
        .clipShape(RoundedRectangle(cornerRadius: t.radiusS))
        .shadow(color: t.fillStrong.opacity(0.04), radius: 4, y: 2)
    }

    // MARK: - Footer

    private var footerBadge: some View {
        VStack(spacing: t.space2XS) {
            DSDivider(theme: t)
            Text("Powered by Figma Design Tokens")
                .font(.system(size: t.fontSizeXS))
                .foregroundColor(t.textWeaker)
            Text("npm run build:tokens")
                .font(.system(size: t.fontSizeXS, weight: .medium, design: .monospaced))
                .foregroundColor(t.accent.opacity(0.7))
        }
        .padding(.vertical, t.spaceL)
        .padding(.bottom, t.space2XL)
    }
}

// MARK: - Custom Corner Shape (iOS 15 compatible)

struct RoundedCornerShape: Shape {
    var radius: CGFloat
    var corners: UIRectCorner

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}
