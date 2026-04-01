# DSDesignSystem

SwiftUI iOS UI Kit demo app powered by Figma design tokens (`master-design-system.json`).

## Run in Xcode

1. Open `DSDesignSystem.xcodeproj`
2. Select scheme **DSDesignSystem**
3. Choose any iOS 15+ Simulator
4. Run (`Cmd + R`)

## Regenerate Design Tokens

```bash
npm run build:tokens
```

This generates:
- `DSDesignSystem/DesignTokens/Colors.swift` (static color tokens)
- `DSDesignSystem/DesignTokens/Spacing.swift`
- `DSDesignSystem/DesignTokens/Radius.swift`
- `DSDesignSystem/DesignTokens/Typography.swift`
- `DSDesignSystem/DesignTokens/Breakpoints.swift`
- `DSDesignSystem/master-design-system.json` (runtime token bundle)

## Architecture

- **DesignSystem.swift** — runtime token loading + reference resolution from bundled JSON
- **Theme.swift** — `DSTheme` maps token paths to semantic colors, spacing, radius, typography with light/dark support
- **Configuration/** — `DSColors` fallbacks, `DSSpacing`, `DSRadius`, `DSTypography` constants
- **Shared/DSReusableComponents.swift** — `DSButton`, `DSAlertView`, `DSChip`, `DSCheckbox`, etc.
- **ComponentCatalog.swift** — component category/variant registry
- **HomeView.swift** — home page listing all 25 component categories
- **ComponentListView.swift** — per-category page with live dark/light toggle
- **ComponentRenderer.swift** — routes each variant kind to its showcase view
- **Components/** — 25 individual showcase views

## Customization

All colors, spacing, radius, and typography flow through `DSTheme`:
- Swap token JSON files to rebrand instantly
- Override `DSColors` fallbacks for non-token builds
- Add new semantic properties to `DSTheme` for new component needs
