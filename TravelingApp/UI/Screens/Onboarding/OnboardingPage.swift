import Foundation
import SwiftUI

/// Plain value type representing a single onboarding slide. Mirrors the
/// `PageData` domain entity on Android but stores localization keys so the
/// copy follows the device locale automatically.
struct OnboardingPage: Identifiable {
    let id = UUID()
    let imageName: String
    let titleKey: LocalizedStringKey
    let bodyKey: LocalizedStringKey
}
