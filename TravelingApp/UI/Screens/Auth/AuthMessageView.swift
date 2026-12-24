import SwiftUI

/// Aviso corto dentro del formulario, en rojo si es un error.
struct AuthMessageView: View {
    @Environment(\.appColors) private var colors

    let text: Text
    var isError = true

    var body: some View {
        text
            .font(AppTypography.chromeHelp)
            .foregroundStyle(isError ? colors.destructive : colors.success)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
