import SwiftUI

struct DSPromoCards: View {
    let theme: DSTheme
    @State private var selectedPlan = 1

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaceL) {

            // MARK: - Promo Cards

            VStack(alignment: .leading, spacing: theme.spaceXS) {
                Text("Promo Cards").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                DSPromoCard(
                    title: "Gift cards",
                    subtitle: "Send gift cards to friends and family",
                    price: "₹ 500.00",
                    imageName: "gift.fill",
                    theme: theme
                )
                .frame(height: 200)

                HStack(spacing: theme.spaceS) {
                    DSPromoCard(
                        title: "Mobile Plans",
                        ctaLabel: "View Plans",
                        imageName: "antenna.radiowaves.left.and.right",
                        gradient: false,
                        theme: theme
                    )
                    .frame(height: 180)

                    DSPromoCard(
                        title: "Unlock Premium",
                        subtitle: "Get unlimited access",
                        ctaLabel: "Subscribe",
                        imageName: "crown.fill",
                        theme: theme
                    )
                    .frame(height: 180)
                }
            }

            DSDivider(theme: theme)

            // MARK: - Card Styles

            VStack(alignment: .leading, spacing: theme.spaceXS) {
                Text("Card Styles").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                DSCard(style: .elevated, theme: theme) {
                    VStack(alignment: .leading, spacing: theme.spaceXS) {
                        Text("Elevated Card")
                            .font(theme.fontSMBold)
                            .foregroundColor(theme.textStrong)
                        Text("Cards with a subtle shadow that lift off the surface.")
                            .font(theme.fontXS)
                            .foregroundColor(theme.textWeak)
                    }
                    .padding(theme.spaceM)
                }

                DSCard(style: .outlined, theme: theme) {
                    VStack(alignment: .leading, spacing: theme.spaceXS) {
                        Text("Outlined Card")
                            .font(theme.fontSMBold)
                            .foregroundColor(theme.textStrong)
                        Text("Cards with a visible border for clear content separation.")
                            .font(theme.fontXS)
                            .foregroundColor(theme.textWeak)
                    }
                    .padding(theme.spaceM)
                }

                DSCard(style: .filled, theme: theme) {
                    VStack(alignment: .leading, spacing: theme.spaceXS) {
                        Text("Filled Card")
                            .font(theme.fontSMBold)
                            .foregroundColor(theme.textStrong)
                        Text("Cards with a brand-tinted background fill.")
                            .font(theme.fontXS)
                            .foregroundColor(theme.textWeak)
                    }
                    .padding(theme.spaceM)
                }
            }

            DSDivider(theme: theme)

            // MARK: - Plan Cards

            VStack(alignment: .leading, spacing: theme.spaceXS) {
                Text("Plan Cards").font(theme.fontXSBold).foregroundColor(theme.textWeak)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: theme.spaceS) {
                        ForEach(0..<3) { idx in
                            DSPlanCard(
                                planName: ["Basic", "Standard", "Premium"][idx],
                                price: ["$9", "$19", "$29"][idx],
                                validity: "/ month",
                                isSelected: selectedPlan == idx,
                                theme: theme
                            )
                            .frame(width: 150)
                            .onTapGesture { withAnimation(.easeInOut) { selectedPlan = idx } }
                        }
                    }
                }
            }
        }
    }
}
