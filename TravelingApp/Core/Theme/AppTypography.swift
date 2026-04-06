import SwiftUI

/// Typography tokens mapped to **iOS Dynamic Type** text styles instead of
/// fixed point sizes. This is the key iOS-HIG difference with Android:
///
/// * On Android we lifted raw `sp` values from Material 3 (57/45/36/32/28…).
/// * On iOS we expose the same semantic names (`headlineMedium`, `bodyLarge`…)
///   but they resolve to `Font.title`, `Font.body`, etc. so text automatically
///   scales with the user's accessibility "Text Size" setting — which is a
///   hard requirement on Apple platforms and something a fixed `.system(size:)`
///   would break.
///
/// Mapping Material-3 → iOS text style (picked to be visually equivalent):
///
///     displayLarge    → .largeTitle    (~34 default)
///     displayMedium   → .largeTitle
///     displaySmall    → .title
///     headlineLarge   → .title         (~28 default)
///     headlineMedium  → .title2        (~22 default)
///     headlineSmall   → .title3        (~20 default)
///     titleLarge      → .title3
///     titleMedium     → .headline      (17 semibold)
///     titleSmall      → .subheadline   (15)
///     bodyLarge       → .body          (17)
///     bodyMedium      → .callout       (16)
///     bodySmall       → .footnote      (13)
///     labelLarge      → .headline      (17 semibold — button labels)
///     labelMedium     → .subheadline
///     labelSmall      → .caption       (12)
enum AppTypography {
    static let displayLarge   = Font.largeTitle.weight(.bold)
    static let displayMedium  = Font.largeTitle
    static let displaySmall   = Font.title

    static let headlineLarge  = Font.title.weight(.semibold)
    static let headlineMedium = Font.title2.weight(.semibold)
    static let headlineSmall  = Font.title3.weight(.semibold)

    static let titleLarge     = Font.title3
    static let titleMedium    = Font.headline
    static let titleSmall     = Font.subheadline.weight(.medium)

    static let bodyLarge      = Font.body
    static let bodyMedium     = Font.callout
    static let bodySmall      = Font.footnote

    static let labelLarge     = Font.headline          // primary button text
    static let labelMedium    = Font.subheadline.weight(.medium)
    static let labelSmall     = Font.caption.weight(.medium)
}
