# DSDesignSystem — New User Guide

Welcome to **DSDesignSystem**, a SwiftUI iOS design system demo app. It showcases UI components driven by **Figma design tokens**, with light/dark theme support and a token build pipeline from JSON → Swift.

---

## What This Project Is

| Aspect | Description |
|--------|-------------|
| **Purpose** | Reference implementation and living catalog of design system components |
| **Platform** | iOS 15+ (SwiftUI) |
| **Design source** | Figma tokens exported as JSON under `tokens/` |
| **App type** | Demo/catalog app — browse 25+ component categories with live theme switching |

This is not a standalone Swift Package yet; it is an Xcode project you run to preview and validate components against design tokens.

---

## Prerequisites

Before you start, install:

1. **Xcode** (with iOS 15+ Simulator)
2. **Node.js** (for the token build script)
3. **Git** (to clone and manage the repo)

No CocoaPods or SPM dependencies are required for the app itself.

---

## Quick Start (5 minutes)

### 1. Clone and open the project

```bash
git clone <repository-url>
cd Design-System-Library
open DSDesignSystem.xcodeproj
```

### 2. Run the app

1. Select the **DSDesignSystem** scheme
2. Choose any **iOS 15+ Simulator**
3. Press **Cmd + R**

You should see the home screen listing all component categories, with a light/dark toggle in the hero header.

### 3. Browse components

- Tap any category card (e.g. **Buttons**, **Alerts**, **Text Inputs**)
- On the detail screen, use **Dark Mode / Light Mode** in the toolbar to preview both themes
- Use the search bar on the home screen to filter by name or description

---

## Project Structure

```
Design-System-Library/
├── DSDesignSystem.xcodeproj/     # Xcode project
├── DSDesignSystem/               # SwiftUI app source
│   ├── DSDesignSystemApp.swift   # App entry point
│   ├── HomeView.swift            # Home catalog grid
│   ├── HomeViewModel.swift       # Theme + search state
│   ├── ComponentCatalog.swift    # 25 component categories registry
│   ├── ComponentListView.swift   # Per-category showcase page
│   ├── ComponentRenderer.swift   # Routes variants → showcase views
│   ├── DesignSystem.swift        # Runtime token loading from JSON
│   ├── Theme.swift               # DSTheme — semantic token API
│   ├── Configuration/            # Fallback colors & constants
│   ├── Shared/                   # Reusable primitives (DSButton, DSChip, etc.)
│   ├── Components/               # 25 showcase views (one folder per component)
│   ├── DesignTokens/
│   │   └── DSVariables.swift     # Auto-generated token constants
│   └── master-design-system.json # Bundled runtime token bundle
├── tokens/                       # Figma token JSON (source of truth)
│   ├── global.json
│   ├── Foundation.json
│   ├── Brand/
│   ├── Alias/
│   ├── Mapped/                   # Light.json, Dark.json (semantic colors)
│   ├── Typography/               # Desktop, Mobile, Tablet
│   ├── Spacing and Radius/       # Compact, Roomy
│   ├── Grids/
│   └── Components/               # Component-level tokens
├── config/
│   └── build-tokens.cjs          # Token build script
└── package.json                  # npm script: build:tokens
```

---

## How Design Tokens Work

Design tokens flow from Figma → JSON → generated Swift → runtime theme.

```mermaid
flowchart LR
    A[Figma Tokens] --> B[tokens/*.json]
    B --> C[npm run build:tokens]
    C --> D[DSVariables.swift]
    C --> E[master-design-system.json]
    D --> F[DSTheme semantic API]
    E --> G[DesignTokens runtime resolver]
    G --> F
    F --> H[Components]
```

### Token layers

| Layer | Location | Role |
|-------|----------|------|
| **Foundation / Brand** | `tokens/Foundation.json`, `tokens/Brand/` | Raw palette and brand values |
| **Alias** | `tokens/Alias/` | Brand-specific mappings (e.g. MobilyConsumer) |
| **Mapped** | `tokens/Mapped/Light.json`, `Dark.json` | Semantic colors (Text.Strong, Fills.Brand-Strong, etc.) |
| **Typography / Spacing** | `tokens/Typography/`, `tokens/Spacing and Radius/` | Font sizes, spacing, radius scales |
| **Components** | `tokens/Components/Components.json` | Per-component sizing (button height, chip padding, etc.) |

### Regenerate tokens after Figma changes

Whenever token JSON changes, run:

```bash
npm run build:tokens
```

This generates:

- **`DSDesignSystem/DesignTokens/DSVariables.swift`** — static constants (spacing, radius, font sizes, color path keys, component dimensions)
- **`DSDesignSystem/master-design-system.json`** — full token bundle loaded at runtime

> **Important:** Do not edit `DSVariables.swift` by hand. It is auto-generated. Edit the JSON under `tokens/` and rebuild.

---

## Architecture Overview

### 1. Runtime token loading (`DesignSystem.swift`)

`DesignTokens.loadFromBundle()` reads `master-design-system.json`, flattens token sets, and resolves references like `{Mapped/Light.Text.Strong}`.

If the bundle file is missing, it falls back to hardcoded defaults in `DesignTokens.fallback`.

### 2. Semantic theme API (`Theme.swift`)

`DSTheme` is the main API components use. It maps semantic names to token paths based on light/dark mode:

```swift
// Example usage inside a component
Text("Hello")
    .foregroundColor(theme.textStrong)
    .padding(theme.spaceM)
    .background(theme.bgCard)
    .clipShape(RoundedRectangle(cornerRadius: theme.radiusM))
```

`DSTheme` exposes:

- **Colors** — surfaces, text, strokes, icons, fills, buttons
- **Spacing & radius** — from `DSVar`
- **Typography** — prebuilt `Font` values
- **Component tokens** — accordion, button, chip, alert, text input, etc.

### 3. Generated constants (`DSVariables.swift`)

`DSVar` holds compile-time values:

- `DSVar.spacing.m`, `DSVar.radius.s`
- `DSVar.fontSize.heading1`
- `DSVar.colorText.strong` — path strings for runtime color resolution
- `DSVar.compButton.heightLarge` — component-specific dimensions

### 4. Reusable primitives (`Shared/DSReusableComponents.swift`)

Shared building blocks such as `DSButton`, `DSIconButton`, `DSAlertView`, `DSChip`, and `DSCheckbox`. Showcase views in `Components/` compose these with `DSTheme`.

### 5. Catalog system

| File | Responsibility |
|------|----------------|
| `ComponentCatalog.swift` | Defines categories, icons, descriptions, and variant kinds |
| `ComponentRenderer.swift` | Switches on `DSComponentKind` to render the right showcase |
| `Components/*/` | Individual showcase implementations |

---

## Available Components (25 categories)

Accordion · Alerts · Button Group · Breadcrumbs · Buttons · Button Icon · Chips · Checkboxes · Data · Loader · Loading Skeletons · Numbered Line · Numerical Inputs · Pagination · Radio Buttons · Progress Bar · Section List · Info List · Slider · Stepper · Tags · Tabs · Toggle · Tooltips · Text Inputs · Promo Cards · Carousel Navigation

Each category has at least one variant (e.g. Buttons: "Type + Tone + State").

---

## Common Tasks

### Preview a component in both themes

1. Open the app
2. Navigate to the component
3. Tap **Dark Mode** / **Light Mode** in the navigation bar

The home screen also has a global theme toggle in the hero header.

### Use a component in your own SwiftUI view

Pass a `DSTheme` instance (components expect it as a parameter):

```swift
struct MyView: View {
    let theme: DSTheme

    var body: some View {
        DSButton(
            title: "Continue",
            variant: .primary,
            tone: .brand,
            size: .medium,
            state: .default,
            theme: theme
        )
    }
}
```

Create theme from loaded tokens:

```swift
let tokens = DesignTokens.loadFromBundle()
let theme = DSTheme(tokens: tokens, mode: .light)
```

### Rebrand or update colors

1. Update token JSON under `tokens/` (especially `Mapped/Light.json` and `Mapped/Dark.json`)
2. Run `npm run build:tokens`
3. Rebuild and run in Xcode

For builds without token JSON, fallback colors live in `Configuration/ColorConfig.swift` (`DSColors`).

### Add a new semantic color to the theme

1. Add the token to `tokens/Mapped/Light.json` and `Dark.json`
2. Run `npm run build:tokens` (updates `DSVar.color*` path constants)
3. Add a property on `DSTheme` in `Theme.swift` that resolves via `c(DSVar.color...., fallback)`

### Add a new component to the catalog

1. Create a showcase view under `DSDesignSystem/Components/DSMyComponent/`
2. Add a case to `DSComponentKind` in `ComponentCatalog.swift`
3. Register the category in `DSCatalog.categories`
4. Add a switch case in `ComponentRenderer.swift`
5. Add the new Swift file to the Xcode project (`project.pbxproj`)

Follow an existing component (e.g. `DSButtons`) for patterns: accept `theme: DSTheme`, use semantic colors/spacing, show state matrices where relevant.

### Update component sizing from Figma

Edit `tokens/Components/Components.json`, then run `npm run build:tokens`. Values flow into `DSVar.comp*` and `DSTheme` component properties.

---

## Token Reference Format

Tokens use the [Design Tokens Community Group](https://design-tokens.github.io/community-group/format/) style:

```json
{
  "Text": {
    "Strong": {
      "$type": "color",
      "$value": "{Neutral Solid.Light.NeutralDark-Strong}"
    }
  }
}
```

References use `{Token.Path}` syntax and are resolved at build time (for numeric values) or runtime (for colors via `DesignTokens.resolve`).

---

## Troubleshooting

| Issue | Likely cause | Fix |
|-------|--------------|-----|
| Colors look wrong or default blue | `master-design-system.json` missing or stale | Run `npm run build:tokens` and ensure the file is in the app bundle |
| Build errors after token changes | Forgot to regenerate | `npm run build:tokens`, then clean build (Cmd+Shift+K) |
| `DSVariables.swift` merge conflicts | Manual edits to generated file | Discard edits, fix `tokens/`, regenerate |
| Component not in app | Not registered or not in Xcode project | Check `ComponentCatalog`, `ComponentRenderer`, and `project.pbxproj` |
| Node script fails | Missing `tokens/` folder | Ensure repo is fully cloned |

---

## Key Conventions

1. **Always use `DSTheme`** for colors, spacing, and typography — avoid hardcoded values in components.
2. **Never edit `DSVariables.swift`** — regenerate from tokens.
3. **Showcase views take `theme: DSTheme`** — keeps light/dark preview consistent.
4. **Fallbacks in `DSColors`** are safety nets, not the primary styling source.
5. **Component tokens** belong in `tokens/Components/Components.json` when they come from Figma.

---

## Where to Go Next

| Goal | Start here |
|------|------------|
| Understand token pipeline | `config/build-tokens.cjs`, `tokens/$metadata.json` |
| See how colors resolve at runtime | `DesignSystem.swift` |
| Learn semantic API | `Theme.swift` |
| Copy button/alert patterns | `Shared/DSReusableComponents.swift` |
| See a full showcase | `Components/DSButtons/DSButtons.swift` |
| Register new components | `ComponentCatalog.swift` + `ComponentRenderer.swift` |

---

## Summary

**DSDesignSystem** is a token-driven SwiftUI catalog app. Figma tokens live in `tokens/`, get compiled via `npm run build:tokens`, and power components through `DSTheme`. Run the Xcode project to browse components, toggle light/dark, and validate design consistency before integrating primitives into production apps.
