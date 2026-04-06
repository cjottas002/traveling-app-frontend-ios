import SwiftUI

/// Design tokens shared by every feature. Ports `Dimens` (spacing, radius,
/// elevation) and the "Ocean Breeze" Material 3 color palette from Android so
/// both platforms stay visually aligned.

// MARK: - Spacing

enum AppSpacing {
    static let xxs: CGFloat = 2
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 16
    static let lg: CGFloat = 24
    static let xl: CGFloat = 32
    static let xxl: CGFloat = 48
}

// MARK: - Icon sizes (iOS HIG — SF Symbols)

enum AppIconSize {
    static let sm: CGFloat = 15   // .footnote-ish glyph
    static let md: CGFloat = 20   // standard inline symbol
    static let lg: CGFloat = 28   // headline / large-title glyph
    static let xl: CGFloat = 44   // minimum touch target
}

// MARK: - Heights / components (iOS HIG)
//
// iOS HIG says any interactive element must be ≥ 44pt on its shortest side to
// be a comfortable touch target. For primary filled buttons Apple samples
// typically use 50pt. Text fields sit at the 44pt minimum. These are the
// *iOS* numbers — they intentionally differ from the Android `Dimens` values.

enum AppDimens {
    static let buttonHeight: CGFloat = 50
    static let textFieldHeight: CGFloat = 44
    static let toolbarHeight: CGFloat = 44       // standard nav bar
    static let largeToolbarHeight: CGFloat = 96  // large title nav bar
    static let tabBarHeight: CGFloat = 49
    static let cardImageHeight: CGFloat = 180
    static let avatarSm: CGFloat = 32
    static let avatarMd: CGFloat = 56
    static let avatarLg: CGFloat = 88
    static let minTouchTarget: CGFloat = 44

    // ── Layout tokens ───────────────────────────────────────
    // These are the "preset" values every screen should consume instead of
    // hardcoding margins. iOS HIG: 20pt horizontal insets on iPhone is the
    // sweet spot that works from iPhone SE up to the Pro Max.
    static let screenPadding: CGFloat = 20       // horizontal margins for root screen content
    static let screenBottomPadding: CGFloat = 24 // comfortable space above home indicator
    static let cardPadding: CGFloat = 20         // inner padding inside an AppCard
    static let cardSpacing: CGFloat = 16         // vertical gap between elements in a card
    static let sectionSpacing: CGFloat = 24      // gap between sections on a screen
}

// MARK: - Corner radius (iOS)
//
// iOS tends to use slightly larger corner radii than Material. Apple's own
// system controls land around 10-14pt for inputs/cards and 22pt for pill
// capsules.

enum AppRadius {
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 22
    static let full: CGFloat = 999
}

// MARK: - Elevation (maps to SwiftUI shadow radius)

enum AppElevation {
    static let none: CGFloat = 0
    static let sm: CGFloat = 1
    static let md: CGFloat = 3
    static let lg: CGFloat = 6
}

// MARK: - Color scheme

/// Full "Ocean Breeze" Material 3 palette, light + dark.
/// Mirrors `core/ui/theme/Color.kt` on Android.
struct AppColorScheme {
    let primary: Color
    let onPrimary: Color
    let primaryContainer: Color
    let onPrimaryContainer: Color

    let secondary: Color
    let onSecondary: Color
    let secondaryContainer: Color
    let onSecondaryContainer: Color

    let tertiary: Color
    let onTertiary: Color
    let tertiaryContainer: Color
    let onTertiaryContainer: Color

    let background: Color
    let onBackground: Color
    let surface: Color
    let onSurface: Color
    let surfaceVariant: Color
    let onSurfaceVariant: Color
    let outline: Color
    let outlineVariant: Color

    let error: Color
    let onError: Color
    let errorContainer: Color
    let onErrorContainer: Color

    static let light = AppColorScheme(
        primary: Color(hex: 0x0097A7),
        onPrimary: Color(hex: 0xFFFFFF),
        primaryContainer: Color(hex: 0xB2EBF2),
        onPrimaryContainer: Color(hex: 0x00363D),

        secondary: Color(hex: 0xFF7043),
        onSecondary: Color(hex: 0xFFFFFF),
        secondaryContainer: Color(hex: 0xFFDBCF),
        onSecondaryContainer: Color(hex: 0x3B0A00),

        tertiary: Color(hex: 0x8D6E63),
        onTertiary: Color(hex: 0xFFFFFF),
        tertiaryContainer: Color(hex: 0xD7CCC8),
        onTertiaryContainer: Color(hex: 0x321911),

        background: Color(hex: 0xFAFDFD),
        onBackground: Color(hex: 0x191C1C),
        surface: Color(hex: 0xFAFDFD),
        onSurface: Color(hex: 0x191C1C),
        surfaceVariant: Color(hex: 0xDBE4E5),
        onSurfaceVariant: Color(hex: 0x3F4949),
        outline: Color(hex: 0x6F7979),
        outlineVariant: Color(hex: 0xBFC8C9),

        error: Color(hex: 0xBA1A1A),
        onError: Color(hex: 0xFFFFFF),
        errorContainer: Color(hex: 0xFFDAD6),
        onErrorContainer: Color(hex: 0x410002)
    )

    static let dark = AppColorScheme(
        primary: Color(hex: 0x4DD9EC),
        onPrimary: Color(hex: 0x003640),
        primaryContainer: Color(hex: 0x004F58),
        onPrimaryContainer: Color(hex: 0xB2EBF2),

        secondary: Color(hex: 0xFFAB91),
        onSecondary: Color(hex: 0x5C1900),
        secondaryContainer: Color(hex: 0x7C2D12),
        onSecondaryContainer: Color(hex: 0xFFDBCF),

        tertiary: Color(hex: 0xBCAAA4),
        onTertiary: Color(hex: 0x3E2723),
        tertiaryContainer: Color(hex: 0x5D4037),
        onTertiaryContainer: Color(hex: 0xD7CCC8),

        background: Color(hex: 0x191C1C),
        onBackground: Color(hex: 0xE1E3E3),
        surface: Color(hex: 0x191C1C),
        onSurface: Color(hex: 0xE1E3E3),
        surfaceVariant: Color(hex: 0x3F4949),
        onSurfaceVariant: Color(hex: 0xBFC8C9),
        outline: Color(hex: 0x899393),
        outlineVariant: Color(hex: 0x3F4949),

        error: Color(hex: 0xFFB4AB),
        onError: Color(hex: 0x690005),
        errorContainer: Color(hex: 0x93000A),
        onErrorContainer: Color(hex: 0xFFDAD6)
    )
}

// MARK: - Environment access

private struct AppColorSchemeKey: EnvironmentKey {
    static let defaultValue: AppColorScheme = .light
}

extension EnvironmentValues {
    var appColors: AppColorScheme {
        get { self[AppColorSchemeKey.self] }
        set { self[AppColorSchemeKey.self] = newValue }
    }
}

/// Top-level modifier applied once in `TravelingAppApp` to inject the right
/// light/dark palette into every descendant via `@Environment(\.appColors)`.
struct TravelingAppTheme: ViewModifier {
    @Environment(\.colorScheme) private var colorScheme

    func body(content: Content) -> some View {
        content
            .environment(\.appColors, colorScheme == .dark ? .dark : .light)
            .tint(colorScheme == .dark ? AppColorScheme.dark.primary : AppColorScheme.light.primary)
    }
}

extension View {
    func travelingAppTheme() -> some View { modifier(TravelingAppTheme()) }
}

// MARK: - Color hex helper

extension Color {
    init(hex: UInt32) {
        let r = Double((hex >> 16) & 0xFF) / 255.0
        let g = Double((hex >> 8) & 0xFF) / 255.0
        let b = Double(hex & 0xFF) / 255.0
        self.init(red: r, green: g, blue: b)
    }
}
