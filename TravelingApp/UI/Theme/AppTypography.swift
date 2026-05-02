import SwiftUI

// MARK: - Font families
//
// Meridian uses three custom families plus SF Pro Text for native iOS chrome.
// Custom fonts must be added to the Xcode project AND registered in
// Info.plist (`UIAppFonts`) before they actually render — until that
// happens, `Font.custom(...)` falls back gracefully to the system font, so
// every screen still works visually with the right size, weight and
// letter-spacing tokens already in place.
//
// PostScript names below match the actual font files. If you ship a
// different file name, only this enum needs to change.

enum AppFontFamily {
    enum Bricolage {
        static let light:    String = "BricolageGrotesque-Light"
        static let regular:  String = "BricolageGrotesque-Regular"
        static let medium:   String = "BricolageGrotesque-Medium"
        static let semibold: String = "BricolageGrotesque-SemiBold"
        static let bold:     String = "BricolageGrotesque-Bold"
        // Italics — Bricolage's italic is real italic, not oblique.
        static let regularItalic: String = "BricolageGrotesque-Italic"
        static let mediumItalic:  String = "BricolageGrotesque-MediumItalic"
    }

    enum Geist {
        static let light:    String = "Geist-Light"
        static let regular:  String = "Geist-Regular"
        static let medium:   String = "Geist-Medium"
        static let semibold: String = "Geist-SemiBold"
        static let bold:     String = "Geist-Bold"
    }

    enum JetBrainsMono {
        static let regular:  String = "JetBrainsMono-Regular"
        static let medium:   String = "JetBrainsMono-Medium"
        static let semibold: String = "JetBrainsMono-SemiBold"
    }
}

// MARK: - Font role
//
// Roles encode (family, weight, size, dynamic-type relativeTo) in one place.
// Wrappers and screens consume `AppTypography.<role>` — they never call
// `.font(.system(...))` directly. This keeps the rebrand to a single file.

enum AppTypography {

    // ── Display (Bricolage Grotesque) ──────────────────────────────
    // Hero titles. Italic emphasis lives in `EditorialTitle` wrapper, not
    // here, because emphasis spans need attributed-string composition.

    /// Splash mark — 48pt 500.
    static let displayHero       = bricolage(.medium, size: 48, relativeTo: .largeTitle)
    /// Auth / onboarding hero — 38pt 500.
    static let displayAuth       = bricolage(.medium, size: 38, relativeTo: .largeTitle)
    /// Booking confirmed hero — 36pt 500.
    static let displayBooking    = bricolage(.medium, size: 36, relativeTo: .largeTitle)
    /// HIG large title — 34pt 500.
    static let displayLargeTitle = bricolage(.medium, size: 34, relativeTo: .largeTitle)
    /// Hotel detail hero (over image) — 32pt 500.
    static let displayHotelHero  = bricolage(.medium, size: 32, relativeTo: .largeTitle)
    /// Section h2 (used in mockup web; rare in the iPhone) — 22pt 500.
    static let displaySection    = bricolage(.medium, size: 22, relativeTo: .title)
    /// Hero stat number (`2 167m`) — 20pt 500.
    static let displayStatNumber = bricolage(.medium, size: 20, relativeTo: .title2)
    /// Card / list item title — 17-18pt 500.
    static let displayCardTitle  = bricolage(.medium, size: 17, relativeTo: .title3)
    /// Reservation item title — 18pt 500.
    static let displayItemTitle  = bricolage(.medium, size: 18, relativeTo: .title3)
    /// Empty-state glyph — 64pt italic 400.
    static let displayEmptyGlyph = bricolageItalic(.regular, size: 64, relativeTo: .largeTitle)

    // ── Body editorial (Geist) ─────────────────────────────────────
    // Lead paragraphs and descriptions. NOT used in chrome.

    /// Lead under hero — 14pt 400.
    static let bodyLead        = geist(.regular, size: 14, relativeTo: .body)
    /// Description / body 13pt — long-form copy.
    static let bodyDescription = geist(.regular, size: 13, relativeTo: .body)
    /// Default body — 16pt 400.
    static let bodyDefault     = geist(.regular, size: 16, relativeTo: .body)

    // ── Chrome (SF Pro Text) ───────────────────────────────────────
    // Anything iOS-native: nav bar buttons, list rows, segmented controls,
    // chips, inputs. Uses Dynamic Type via `Font.system(size: ...)` so users
    // can still scale text in Accessibility Settings.

    /// Nav bar button (`Atras`, `Editar`) — 17pt 400. Bold variant 600 for
    /// principal action ("Publicar").
    static let chromeNavButton     = Font.system(size: 17, weight: .regular, design: .default)
    static let chromeNavButtonBold = Font.system(size: 17, weight: .semibold, design: .default)
    /// Small-title nav title — 17pt 600.
    static let chromeNavTitle      = Font.system(size: 17, weight: .semibold, design: .default)
    /// List row body / input value — 17pt 400.
    static let chromeListRow       = Font.system(size: 17, weight: .regular, design: .default)
    /// Form field mini label — 12pt 400.
    static let chromeFieldLabel    = Font.system(size: 12, weight: .regular, design: .default)
    /// Segmented control / chip — 13pt 500.
    static let chromeSegmented     = Font.system(size: 13, weight: .medium, design: .default)
    /// Profile hero card name — 20pt 600.
    static let chromeHeroName      = Font.system(size: 20, weight: .semibold, design: .default)
    /// Profile hero meta — 13pt 400.
    static let chromeHeroMeta      = Font.system(size: 13, weight: .regular, design: .default)
    /// Status pill — 11pt 600.
    static let chromeStatusPill    = Font.system(size: 11, weight: .semibold, design: .default)
    /// Help / hint text — 12pt 400.
    static let chromeHelp          = Font.system(size: 12, weight: .regular, design: .default)
    /// Tab bar label — 10pt 500.
    static let chromeTabLabel      = Font.system(size: 10, weight: .medium, design: .default)
    /// Primary button label — 17pt 600.
    static let chromeButton        = Font.system(size: 17, weight: .semibold, design: .default)
    /// Status bar font — 16pt 600 (rarely used; iOS draws this).
    static let chromeStatusBar     = Font.system(size: 16, weight: .semibold, design: .default)
    /// Sub-link below CTAs — 15pt 400.
    static let chromeLink          = Font.system(size: 15, weight: .regular, design: .default)
    /// Greeting line on home top ("— Buenas tardes" treated as chrome size).
    static let chromeGreeting      = Font.system(size: 13, weight: .regular, design: .default)

    // ── Mono meta-layer (JetBrains Mono) ───────────────────────────
    // Editorial labels: eyebrows, codes, prices, caps. Always uppercase
    // with letter-spacing (apply via `.tracking(...)`).

    /// Eyebrow ("— ESTA SEMANA · MARRUECOS") — 11pt 500 uppercase.
    static let monoEyebrow      = jetbrains(.medium, size: 11, relativeTo: .footnote)
    /// Subtler eyebrow / step indicator (onboarding "01 / 03 · DISCOVER") — 10pt 500.
    static let monoEyebrowSm    = jetbrains(.medium, size: 10, relativeTo: .caption)
    /// Section title mono ("— CERCA DE TI") — 11pt 500 uppercase.
    static let monoSectionTitle = jetbrains(.medium, size: 11, relativeTo: .footnote)
    /// Reservation code ("TRV-8211 · HOTEL") — 9pt 400 uppercase.
    static let monoCode         = jetbrains(.regular, size: 9, relativeTo: .caption2)
    /// Loc / meta caps under titles — 9pt 400.
    static let monoLoc          = jetbrains(.regular, size: 9, relativeTo: .caption2)
    /// Price hero (hotel detail right side) — 22pt 600.
    static let monoPriceHero    = jetbrains(.semibold, size: 22, relativeTo: .title2)
    /// Price big total ("€ 372") — 18pt 600.
    static let monoPriceTotal   = jetbrains(.semibold, size: 18, relativeTo: .title3)
    /// Price standard (home row, hcard) — 16pt 600.
    static let monoPrice        = jetbrains(.semibold, size: 16, relativeTo: .body)
    /// Price small caption ("/ NOCHE") — 8pt 400 uppercase.
    static let monoPriceCaption = jetbrains(.regular, size: 8, relativeTo: .caption2)
    /// Stat label ("ALTITUD MEDIA") — 8pt 400 uppercase.
    static let monoStatLabel    = jetbrains(.regular, size: 8, relativeTo: .caption2)
    /// Sync badge — 8pt 600 uppercase.
    static let monoSyncBadge    = jetbrains(.semibold, size: 8, relativeTo: .caption2)
    /// Amenity tag — 9pt 400 uppercase.
    static let monoAmenity      = jetbrains(.regular, size: 9, relativeTo: .caption2)

    // ── Builders ───────────────────────────────────────────────────

    enum Weight { case light, regular, medium, semibold, bold }

    private static func bricolage(_ weight: Weight, size: CGFloat, relativeTo style: Font.TextStyle) -> Font {
        Font.custom(bricolageName(weight), size: size, relativeTo: style)
    }

    private static func bricolageItalic(_ weight: Weight, size: CGFloat, relativeTo style: Font.TextStyle) -> Font {
        let name: String
        switch weight {
        case .medium:  name = AppFontFamily.Bricolage.mediumItalic
        default:       name = AppFontFamily.Bricolage.regularItalic
        }
        return Font.custom(name, size: size, relativeTo: style)
    }

    private static func geist(_ weight: Weight, size: CGFloat, relativeTo style: Font.TextStyle) -> Font {
        Font.custom(geistName(weight), size: size, relativeTo: style)
    }

    private static func jetbrains(_ weight: Weight, size: CGFloat, relativeTo style: Font.TextStyle) -> Font {
        Font.custom(jetbrainsName(weight), size: size, relativeTo: style)
    }

    private static func bricolageName(_ w: Weight) -> String {
        switch w {
        case .light:    return AppFontFamily.Bricolage.light
        case .regular:  return AppFontFamily.Bricolage.regular
        case .medium:   return AppFontFamily.Bricolage.medium
        case .semibold: return AppFontFamily.Bricolage.semibold
        case .bold:     return AppFontFamily.Bricolage.bold
        }
    }

    private static func geistName(_ w: Weight) -> String {
        switch w {
        case .light:    return AppFontFamily.Geist.light
        case .regular:  return AppFontFamily.Geist.regular
        case .medium:   return AppFontFamily.Geist.medium
        case .semibold: return AppFontFamily.Geist.semibold
        case .bold:     return AppFontFamily.Geist.bold
        }
    }

    private static func jetbrainsName(_ w: Weight) -> String {
        switch w {
        case .medium:   return AppFontFamily.JetBrainsMono.medium
        case .semibold: return AppFontFamily.JetBrainsMono.semibold
        default:        return AppFontFamily.JetBrainsMono.regular
        }
    }

    // ── Legacy Material-3 aliases (kept while screens migrate) ───
    // Mapped to the closest Meridian role. Prefer the new roles in
    // any new code; these only exist to keep existing wrappers
    // compiling during the rebrand.
    static let displayLarge:   Font = displayLargeTitle
    static let displayMedium:  Font = displayBooking
    static let displaySmall:   Font = displaySection

    static let headlineLarge:  Font = displayAuth
    static let headlineMedium: Font = displaySection
    static let headlineSmall:  Font = displayCardTitle

    static let titleLarge:     Font = displayCardTitle
    static let titleMedium:    Font = chromeNavTitle
    static let titleSmall:     Font = chromeSegmented

    static let bodyLarge:      Font = chromeListRow
    static let bodyMedium:     Font = bodyDefault
    static let bodySmall:      Font = bodyDescription

    static let labelLarge:     Font = chromeButton
    static let labelMedium:    Font = chromeSegmented
    static let labelSmall:     Font = chromeFieldLabel
}

// MARK: - Tracking (letter-spacing)
//
// Meridian relies heavily on letter-spacing on display + mono. Apply via
// `.tracking(AppTracking.X)` on Text views.

enum AppTracking {
    /// Display titles — `-0.025em` of, say, 38pt = ~-0.95pt.
    static let displayTight: CGFloat   = -0.95
    /// Display medium tightness.
    static let displayMedium: CGFloat  = -0.7
    /// Display small tightness — large title 34pt.
    static let displaySoft: CGFloat    = -0.5
    /// Card title (`-0.01em` of 17pt).
    static let cardTitle: CGFloat      = -0.17

    /// Mono uppercase tracking — top tier (eyebrow hero).
    static let monoXl: CGFloat = 2.0   // ~0.18em on 11pt
    /// Mono uppercase — section / sub eyebrow.
    static let monoLg: CGFloat = 1.7   // ~0.16em on 11pt
    /// Mono uppercase — loc / meta caps.
    static let monoMd: CGFloat = 1.3   // ~0.14em on 9pt
    /// Mono uppercase — caption.
    static let monoSm: CGFloat = 1.1   // ~0.12em on 9pt
    /// Mono uppercase — small caps.
    static let monoXs: CGFloat = 0.8   // ~0.10em on 8pt
    /// Status pill.
    static let pill: CGFloat   = 0.4   // ~0.04em on 11pt
}
