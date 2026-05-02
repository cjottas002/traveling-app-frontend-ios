import Foundation
import SwiftUI

/// Modelo de una pagina del onboarding. Cada pagina es una foto full-bleed
/// con scrim oscuro encima, una etiqueta de localizacion arriba a la
/// izquierda, un titular dividido en parte regular + emfasis (italic ember)
/// y un cuerpo corto.
///
/// El `stepLabel` viaja como `LocalizedStringResource` porque la vista lo
/// resuelve a `String` para concatenarlo con el numero de pagina antes de
/// mostrarlo (`"01 / 03 · DISCOVER"`).
struct OnboardingPage: Identifiable {
    let id = UUID()
    let imageName: String
    let locKey: LocalizedStringKey
    let stepLabel: LocalizedStringResource
    let titleLeadKey: LocalizedStringKey
    let titleEmphasisKey: LocalizedStringKey
    let bodyKey: LocalizedStringKey
}
