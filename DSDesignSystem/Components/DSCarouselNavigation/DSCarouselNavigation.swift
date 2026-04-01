import SwiftUI

struct DSCarouselNavigationView: View {
    let theme: DSTheme
    @State private var productPage = 0
    @State private var promoPage = 0
    @State private var servicePage = 0

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaceL) {

            // MARK: - Product Carousel

            VStack(alignment: .leading, spacing: theme.spaceXS) {
                Text("Product Carousel").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                DSCarousel(pageCount: 4, currentPage: $productPage, indicatorStyle: .dots, theme: theme) { index in
                    productSlide(index: index)
                }
                .frame(height: 200)
            }

            DSDivider(theme: theme)

            // MARK: - Promo Carousel (line indicators)

            VStack(alignment: .leading, spacing: theme.spaceXS) {
                Text("Promo Carousel").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                DSCarousel(pageCount: 3, currentPage: $promoPage, indicatorStyle: .line, theme: theme) { index in
                    promoSlide(index: index)
                }
                .frame(height: 220)
            }

            DSDivider(theme: theme)

            // MARK: - Services Carousel

            VStack(alignment: .leading, spacing: theme.spaceXS) {
                Text("Services Carousel").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                DSCarousel(pageCount: 3, currentPage: $servicePage, indicatorStyle: .numbered, theme: theme) { index in
                    serviceSlide(index: index)
                }
                .frame(height: 260)
            }

            DSDivider(theme: theme)

            // MARK: - Indicator Styles

            VStack(alignment: .leading, spacing: theme.spaceS) {
                Text("Indicator Styles").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                HStack(spacing: theme.spaceXL) {
                    VStack(spacing: theme.spaceXS) {
                        Text("Dots").font(theme.fontXS).foregroundColor(theme.textWeaker)
                        DSCarouselIndicator(total: 5, current: 2, style: .dots, theme: theme)
                    }
                    VStack(spacing: theme.spaceXS) {
                        Text("Line").font(theme.fontXS).foregroundColor(theme.textWeaker)
                        DSCarouselIndicator(total: 4, current: 1, style: .line, theme: theme)
                    }
                    VStack(spacing: theme.spaceXS) {
                        Text("Numbered").font(theme.fontXS).foregroundColor(theme.textWeaker)
                        DSCarouselIndicator(total: 3, current: 0, style: .numbered, theme: theme)
                    }
                }
                .frame(maxWidth: .infinity)
            }
        }
    }

    // MARK: - Slide Builders

    private func productSlide(index: Int) -> some View {
        let icons = ["iphone", "desktopcomputer", "applewatch", "airpodspro"]
        let titles = ["iPhone 16", "Mac Studio", "Apple Watch", "AirPods Pro"]
        let colors: [Color] = [theme.bgBrand, theme.bgAlternative, theme.bgBrand.opacity(0.8), theme.bgAlternative.opacity(0.8)]

        return VStack(spacing: theme.spaceS) {
            Image(systemName: icons[index])
                .font(.system(size: theme.iconSizeLG * 2))
                .foregroundColor(.white.opacity(0.9))
            Text(titles[index])
                .font(theme.fontLGBold)
                .foregroundColor(.white)
            Text("Discover now")
                .font(theme.fontXSBold)
                .foregroundColor(theme.accent)
                .padding(.horizontal, theme.spaceM)
                .padding(.vertical, theme.spaceXS)
                .background(Color.white)
                .clipShape(Capsule())
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            LinearGradient(colors: [colors[index], colors[index].opacity(0.6)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
        )
        .clipShape(RoundedRectangle(cornerRadius: theme.radiusM))
    }

    private func promoSlide(index: Int) -> some View {
        let titles = ["Unlimited usage.\nNo restrictions.", "Always Connected", "Premium Support"]
        let icons = ["infinity", "wifi", "headphones"]

        return VStack(alignment: .leading, spacing: theme.spaceS) {
            Image(systemName: icons[index])
                .font(.system(size: theme.iconSizeLG * 1.5))
                .foregroundColor(.white.opacity(0.8))
            Spacer()
            Text(titles[index])
                .font(theme.fontLGBold)
                .foregroundColor(.white)
            Button {} label: {
                Text("Learn more")
                    .font(theme.fontXSBold)
                    .foregroundColor(theme.accent)
                    .padding(.horizontal, theme.spaceM)
                    .padding(.vertical, theme.spaceXS)
                    .background(Color.white)
                    .clipShape(Capsule())
            }
        }
        .padding(theme.spaceM)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .background(
            LinearGradient(colors: [theme.bgBrand.opacity(0.9), theme.bgAlternative],
                           startPoint: .leading, endPoint: .trailing)
        )
        .clipShape(RoundedRectangle(cornerRadius: theme.radiusM))
    }

    private func serviceSlide(index: Int) -> some View {
        let titles = ["Additional services", "Data Boosters", "Roaming Packs"]
        let labels = [["Lorem ipsum", "Lorem ipsum", "Lorem ipsum"],
                      ["5GB Pack", "10GB Pack", "Unlimited"],
                      ["Europe", "Asia", "Americas"]]

        return VStack(alignment: .leading, spacing: theme.spaceS) {
            Text(titles[index])
                .font(theme.fontLGBold)
                .foregroundColor(.white)

            HStack(spacing: theme.space2XS) {
                Image(systemName: "circle.fill")
                    .font(.system(size: theme.space2XS))
                    .foregroundColor(.white.opacity(0.6))
                Text("Label")
                    .font(theme.fontSM)
                    .foregroundColor(.white.opacity(0.8))
            }

            HStack(alignment: .firstTextBaseline, spacing: theme.space2XS) {
                Text("$9.99/month")
                    .font(theme.fontXSBold)
                    .foregroundColor(.white)
                Text("excl. VAT")
                    .font(theme.fontXS)
                    .foregroundColor(.white.opacity(0.5))
            }

            VStack(spacing: theme.space2XS) {
                ForEach(labels[index], id: \.self) { label in
                    HStack {
                        Text(label)
                            .font(theme.fontXS)
                            .foregroundColor(.white)
                        Spacer()
                    }
                    .padding(.horizontal, theme.spaceXS)
                    .padding(.vertical, theme.space2XS)
                    .background(Color.white.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: theme.radius2XS))
                }
            }

            Spacer(minLength: 0)

            HStack(spacing: theme.spaceXS) {
                Text("Label").font(theme.fontXS).foregroundColor(.white.opacity(0.5))
                Spacer()
                Text("Label").font(theme.fontXS).foregroundColor(.white.opacity(0.5))
            }
        }
        .padding(theme.spaceM)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .background(theme.isDark ? theme.bgRaised : theme.bgBrand)
        .clipShape(RoundedRectangle(cornerRadius: theme.radiusM))
    }
}
