import SwiftUI

// MARK: - Brand palette ("Meridian")
//
// Single source of truth for every HEX in the app. Screens and wrappers must
// consume `AppColorScheme` (semantic) — NOT `MeridianColor` directly. The
// raw enum exists so the semantic palette can be expressed declaratively in
// one place, light + dark.

enum MeridianColor {
    // Ink — deep ocean tint. Hero backgrounds, primary CTA in auth.
    static let ink   = Color(hex: 0x0B2A3A)
    static let ink2  = Color(hex: 0x14405A)
    static let ink3  = Color(hex: 0x1D5A7A) // iOS system-blue alias (nav tint)

    // Ember — accent. Italic emphasis, key labels, ember dot, active tab.
    static let ember     = Color(hex: 0xF26B4E)
    static let ember2    = Color(hex: 0xD9482C)
    static let emberSoft = Color(hex: 0xFFE3DA)

    // Bone — warm cream. Text on ink, secondary surfaces.
    static let bone  = Color(hex: 0xF4EFE7)
    static let bone2 = Color(hex: 0xEBE3D5)
    static let bone3 = Color(hex: 0xDCD2BE)

    // Paper — app background. Warmer than white.
    static let paper = Color(hex: 0xFBF8F2)

    // Char — text scale on paper.
    static let char  = Color(hex: 0x14181C)
    static let char2 = Color(hex: 0x3D464D)
    static let char3 = Color(hex: 0x6B7680) // muted

    // Status / role accents.
    static let citrine     = Color(hex: 0xE5B342)
    static let citrineDeep = Color(hex: 0x8B6A18) // accessible-on-citrine
    static let moss        = Color(hex: 0x2F5D3E)
    static let rust        = Color(hex: 0xB23A2C)
    static let business    = Color(hex: 0x6B4FB8) // admin role flows

    // iOS HIG semantic tokens — kept identical to native iOS values so the
    // app feels native (settings background, separators, secondary labels).
    static let groupedBackground = Color(hex: 0xF2F2F7)
    static let separator         = Color(red: 60.0/255, green: 60.0/255, blue: 67.0/255, opacity: 0.18)
    static let separatorStrong   = Color(red: 60.0/255, green: 60.0/255, blue: 67.0/255, opacity: 0.36)
    static let placeholderText   = Color(hex: 0xC7C7CC)
    static let secondaryLabel    = Color(hex: 0x8E8E93)
    static let tertiaryFill      = Color(red: 118.0/255, green: 118.0/255, blue: 128.0/255, opacity: 0.12)

    // Tinted backgrounds for status pills (12-18% of the role color).
    static let mossTinted    = Color(red: 47.0/255,  green: 93.0/255,  blue: 62.0/255,  opacity: 0.15)
    static let citrineTinted = Color(red: 229.0/255, green: 179.0/255, blue: 66.0/255,  opacity: 0.18)
    static let rustTinted    = Color(red: 178.0/255, green: 58.0/255,  blue: 44.0/255,  opacity: 0.15)

    // Common overlays used over hero images.
    static let inkOverlayHeavy  = Color.black.opacity(0.85)
    static let pillBlurBg       = Color(red: 20.0/255, green: 24.0/255, blue: 28.0/255, opacity: 0.45)
}

// MARK: - Color scheme (semantic, light + dark)
//
// Exposes BOTH the Meridian-native names (ink, ember, paper, …) and the
// Material-3 names (primary, onPrimary, surface, …). The legacy aliases let
// existing wrappers keep compiling while we migrate to Meridian-native names
// screen by screen.

struct AppColorScheme {
    // ── Meridian semantic tokens ─────────────────────────────────────
    // Brand
    let ink: Color
    let ink2: Color
    let ink3: Color           // iOS tint / "system blue"
    let ember: Color
    let ember2: Color
    let emberSoft: Color
    let bone: Color
    let bone2: Color
    let bone3: Color
    let paper: Color          // app background
    let char: Color           // primary text
    let char2: Color          // secondary text
    let muted: Color          // tertiary text / captions

    // Status / role
    let citrine: Color
    let citrineDeep: Color
    let moss: Color
    let rust: Color
    let business: Color       // admin role accent

    // iOS HIG aliases
    let tint: Color                 // ink3 — system blue
    let destructive: Color          // rust
    let success: Color              // moss
    let groupedBackground: Color    // #F2F2F7
    let separator: Color
    let separatorStrong: Color
    let placeholderText: Color
    let secondaryLabel: Color
    let tertiaryFill: Color

    // Status pill backgrounds
    let mossTinted: Color
    let citrineTinted: Color
    let rustTinted: Color

    // Hero overlays
    let pillBlurBg: Color

    // ── Material-3 compatibility aliases ─────────────────────────────
    // Mapped to Meridian so existing wrappers (PrimaryButton, AppCard,
    // SecondaryButton, AppTextField, PagerIndicator) keep compiling.
    var primary: Color              { ink }
    var onPrimary: Color            { bone }
    var primaryContainer: Color     { emberSoft }
    var onPrimaryContainer: Color   { ink }

    var secondary: Color            { ember }
    var onSecondary: Color          { .white }
    var secondaryContainer: Color   { emberSoft }
    var onSecondaryContainer: Color { ember2 }

    var tertiary: Color             { business }
    var onTertiary: Color           { .white }
    var tertiaryContainer: Color    { bone2 }
    var onTertiaryContainer: Color  { ink }

    var background: Color           { paper }
    var onBackground: Color         { char }
    var surface: Color              { surfaceCard }
    var onSurface: Color            { char }
    var surfaceVariant: Color       { tertiaryFill }
    var onSurfaceVariant: Color     { char2 }
    var outline: Color              { separatorStrong }
    var outlineVariant: Color       { separator }

    var error: Color                { rust }
    var onError: Color              { .white }
    var errorContainer: Color       { rustTinted }
    var onErrorContainer: Color     { rust }

    // Card surface (insetGrouped cards). White in light, ink2 in dark.
    let surfaceCard: Color

    // ── Schemes ──────────────────────────────────────────────────────
    static let light = AppColorScheme(
        ink: MeridianColor.ink,
        ink2: MeridianColor.ink2,
        ink3: MeridianColor.ink3,
        ember: MeridianColor.ember,
        ember2: MeridianColor.ember2,
        emberSoft: MeridianColor.emberSoft,
        bone: MeridianColor.bone,
        bone2: MeridianColor.bone2,
        bone3: MeridianColor.bone3,
        paper: MeridianColor.paper,
        char: MeridianColor.char,
        char2: MeridianColor.char2,
        muted: MeridianColor.char3,
        citrine: MeridianColor.citrine,
        citrineDeep: MeridianColor.citrineDeep,
        moss: MeridianColor.moss,
        rust: MeridianColor.rust,
        business: MeridianColor.business,
        tint: MeridianColor.ink3,
        destructive: MeridianColor.rust,
        success: MeridianColor.moss,
        groupedBackground: MeridianColor.groupedBackground,
        separator: MeridianColor.separator,
        separatorStrong: MeridianColor.separatorStrong,
        placeholderText: MeridianColor.placeholderText,
        secondaryLabel: MeridianColor.secondaryLabel,
        tertiaryFill: MeridianColor.tertiaryFill,
        mossTinted: MeridianColor.mossTinted,
        citrineTinted: MeridianColor.citrineTinted,
        rustTinted: MeridianColor.rustTinted,
        pillBlurBg: MeridianColor.pillBlurBg,
        surfaceCard: .white
    )

    static let dark = AppColorScheme(
        ink: MeridianColor.bone,         // role inversion: bone speaks on dark
        ink2: MeridianColor.bone2,
        ink3: Color(hex: 0x4DD9EC),      // brighter tint on dark
        ember: MeridianColor.ember,
        ember2: MeridianColor.ember2,
        emberSoft: Color(hex: 0x7C2D12),
        bone: MeridianColor.ink,
        bone2: MeridianColor.ink2,
        bone3: MeridianColor.ink3,
        paper: MeridianColor.ink,        // dark background = ink
        char: MeridianColor.bone,
        char2: Color(hex: 0xBFC8C9),
        muted: Color(hex: 0x899393),
        citrine: MeridianColor.citrine,
        citrineDeep: Color(hex: 0xE5B342),
        moss: Color(hex: 0x6FAE7E),
        rust: Color(hex: 0xE57364),
        business: Color(hex: 0x9B82E0),
        tint: Color(hex: 0x4DD9EC),
        destructive: Color(hex: 0xE57364),
        success: Color(hex: 0x6FAE7E),
        groupedBackground: Color(hex: 0x000000),
        separator: Color(red: 84.0/255, green: 84.0/255, blue: 88.0/255, opacity: 0.65),
        separatorStrong: Color(red: 84.0/255, green: 84.0/255, blue: 88.0/255, opacity: 0.85),
        placeholderText: Color(hex: 0x48484A),
        secondaryLabel: Color(hex: 0x8E8E93),
        tertiaryFill: Color(red: 118.0/255, green: 118.0/255, blue: 128.0/255, opacity: 0.24),
        mossTinted: Color(red: 47.0/255,  green: 93.0/255,  blue: 62.0/255,  opacity: 0.30),
        citrineTinted: Color(red: 229.0/255, green: 179.0/255, blue: 66.0/255,  opacity: 0.30),
        rustTinted: Color(red: 178.0/255, green: 58.0/255,  blue: 44.0/255,  opacity: 0.30),
        pillBlurBg: Color(red: 20.0/255, green: 24.0/255, blue: 28.0/255, opacity: 0.55),
        surfaceCard: Color(hex: 0x1C1F22) // raised surface in dark
    )
}

// MARK: - Spacing (semantic gaps)

enum AppSpacing {
    static let xxs: CGFloat = 2
    static let xs:  CGFloat = 4
    static let sm:  CGFloat = 8
    static let md:  CGFloat = 16
    static let lg:  CGFloat = 24
    static let xl:  CGFloat = 32
    static let xxl: CGFloat = 48
}

// MARK: - Layout presets
//
// Per HIG, iPhone screens use 20pt horizontal margins (works from SE up to
// Pro Max). Onboarding uses 24 because the hero needs a slightly tighter
// reading column. These are presets — every screen consumes them, never
// hardcoded literals.

enum AppLayout {
    static let screenHorizontal: CGFloat   = 20
    static let onboardingHorizontal: CGFloat = 24
    static let screenBottom: CGFloat       = 24
    static let cardPadding: CGFloat        = 16
    static let groupedListInset: CGFloat   = 16
    static let separatorInset: CGFloat     = 16
    static let sectionSpacing: CGFloat     = 24
    static let cardSpacing: CGFloat        = 16
    static let formFieldVertical: CGFloat  = 12
    static let listRowVertical: CGFloat    = 11
}

// MARK: - HIG component dimens

enum AppDimens {
    // Top-level chrome
    static let statusBar: CGFloat        = 56     // with Dynamic Island
    static let navBar: CGFloat           = 44     // small title nav bar
    static let largeTitleBlock: CGFloat  = 96     // 34pt title + breathing room
    static let tabBar: CGFloat           = 84     // 49 UITabBar + 34 safe + 1 hairline
    static let tabBarPaddingBottom: CGFloat = 22
    static let safeAreaBottom: CGFloat   = 34

    // Controls
    static let buttonHeight: CGFloat     = 50     // primary buttons (HIG)
    static let textFieldHeight: CGFloat  = 44     // min touch target
    static let searchBarHeight: CGFloat  = 36
    static let segmentedHeight: CGFloat  = 32
    static let chipHeight: CGFloat       = 28
    static let minTouchTarget: CGFloat   = 44

    // Lists
    static let listRowMinHeight: CGFloat = 44
    static let listRowIcon: CGFloat      = 29     // colored rounded square in iOS Settings
    static let listRowIconRadius: CGFloat = 7
    static let transportRowIcon: CGFloat = 44     // bone bg, radius 10

    // Avatars / thumbs
    static let avatarSm: CGFloat         = 32
    static let avatarMd: CGFloat         = 36     // home header
    static let avatarLg: CGFloat         = 60     // profile hero
    static let thumbnailMd: CGFloat      = 56     // home row thumb
    static let thumbnailLg: CGFloat      = 88     // hotel hcard

    // Hero
    static let heroHotelDetail: CGFloat  = 320
    static let heroDestDetail: CGFloat   = 280
    static let cardImageHeight: CGFloat  = 180

    // Floating chrome
    static let blurPill: CGFloat         = 30     // back/save floating over hero
    static let homeIndicatorWidth: CGFloat = 134
    static let homeIndicatorHeight: CGFloat = 5
    static let hairline: CGFloat         = 0.5

    // ── Legacy layout aliases (kept for existing wrappers/screens) ──
    static let screenPadding: CGFloat       = AppLayout.screenHorizontal
    static let screenBottomPadding: CGFloat = AppLayout.screenBottom
    static let cardPadding: CGFloat         = AppLayout.cardPadding
    static let cardSpacing: CGFloat         = AppLayout.cardSpacing
    static let sectionSpacing: CGFloat      = AppLayout.sectionSpacing
    static let toolbarHeight: CGFloat       = AppDimens.navBar
    static let largeToolbarHeight: CGFloat  = AppDimens.largeTitleBlock
    static let tabBarHeight: CGFloat        = 49
}

// MARK: - Corner radius
//
// HIG button radius is 14pt (vs 10dp on Android). Card radius converges at
// 12pt on both platforms. Pill chips and status pills use radius 100.

enum AppRadius {
    static let none:  CGFloat = 0
    static let xs:    CGFloat = 6      // status pill, amenity tag
    static let sm:    CGFloat = 8
    static let md:    CGFloat = 10     // search bar, segmented inner option, list row icon, hcard image
    static let lg:    CGFloat = 12     // card insetGrouped, profile hero card
    static let xl:    CGFloat = 14     // primary button, featured card home
    static let xxl:   CGFloat = 22
    static let pill:  CGFloat = 100    // chips, status pills
    static let full:  CGFloat = 999    // avatars, dots
}

// MARK: - Elevation (shadow)
//
// Meridian uses very soft shadows — nothing like Material elevation. The
// presets are described as `(radius, y, opacity)` and applied via
// `.shadow(color: ink.opacity(opacity), radius: r, x: 0, y: y)`.

struct AppShadow {
    let radius: CGFloat
    let y: CGFloat
    let opacity: Double

    static let none = AppShadow(radius: 0, y: 0, opacity: 0)
    static let sm   = AppShadow(radius: 3, y: 1, opacity: 0.04)   // insetGrouped cards
    static let md   = AppShadow(radius: 3, y: 1, opacity: 0.06)   // segmented selected option
    static let lg   = AppShadow(radius: 16, y: 4, opacity: 0.18)  // app icon mockup
}

extension View {
    func appShadow(_ shadow: AppShadow, color: Color = MeridianColor.ink) -> some View {
        self.shadow(
            color: color.opacity(shadow.opacity),
            radius: shadow.radius,
            x: 0,
            y: shadow.y
        )
    }
}

// Legacy radius-only elevation values (kept for older wrappers that pass
// `AppElevation.lg` straight into `.shadow(radius:)`). Prefer `AppShadow`
// + `appShadow(...)` going forward.
enum AppElevation {
    static let none: CGFloat = 0
    static let sm:   CGFloat = 1
    static let md:   CGFloat = 3
    static let lg:   CGFloat = 6
}

// MARK: - Icon sizes (SF Symbols)

enum AppIconSize {
    static let xs:  CGFloat = 14    // inline glyph
    static let sm:  CGFloat = 16    // footnote
    static let md:  CGFloat = 20    // standard
    static let lg:  CGFloat = 26    // tab bar glyph
    static let xl:  CGFloat = 28    // tab bar container
    static let xxl: CGFloat = 44    // min touch target
}

// MARK: - Status pill style
//
// Predefined (background + foreground) pairs for status indicators
// (reservation states, sync badges).

struct AppStatusStyle {
    let background: Color
    let foreground: Color

    static func ok(_ scheme: AppColorScheme) -> AppStatusStyle {
        .init(background: scheme.mossTinted, foreground: scheme.moss)
    }

    static func pending(_ scheme: AppColorScheme) -> AppStatusStyle {
        .init(background: scheme.citrineTinted, foreground: scheme.citrineDeep)
    }

    static func error(_ scheme: AppColorScheme) -> AppStatusStyle {
        .init(background: scheme.rustTinted, foreground: scheme.rust)
    }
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
/// light/dark Meridian palette into every descendant, plus the system tint
/// that drives nav buttons and links.
struct TravelingAppTheme: ViewModifier {
    @Environment(\.colorScheme) private var colorScheme

    func body(content: Content) -> some View {
        let scheme: AppColorScheme = (colorScheme == .dark) ? .dark : .light
        return content
            .environment(\.appColors, scheme)
            .tint(scheme.tint)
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
