import SwiftUI
import UIKit

/// Campo de texto Meridian. Mientras no tengamos el wrapper definitivo de
/// formulario `insetGrouped` (label arriba en mini + value 17pt SF Pro),
/// este componente cubre los inputs sueltos sobre fondos no-card. Usa el
/// fill HIG `tertiaryFill` para leer bien sobre cualquier superficie.
///
/// Layout:
/// ```
/// LABEL (12pt, secondaryLabel)
/// ┌──────────────────────────────┐
/// │ [icon]  valor 17pt SF Pro │eye│
/// └──────────────────────────────┘
/// ```
struct TravelTextField: View {
    @Environment(\.appColors) private var colors

    let labelKey: LocalizedStringKey
    @Binding var text: String
    var isPassword: Bool = false
    var keyboardType: UIKeyboardType = .default
    var leadingSystemImage: String? = nil

    @State private var isPasswordVisible = false
    @FocusState private var isFocused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.xs) {
            Text(labelKey)
                .font(AppTypography.chromeFieldLabel)
                .foregroundStyle(colors.secondaryLabel)

            HStack(spacing: AppSpacing.sm) {
                if let leadingSystemImage {
                    Image(systemName: leadingSystemImage)
                        .font(.system(size: AppIconSize.md, weight: .regular))
                        .foregroundStyle(isFocused ? colors.tint : colors.muted)
                        .frame(width: 22)
                }

                Group {
                    if isPassword && !isPasswordVisible {
                        SecureField("", text: $text)
                    } else {
                        TextField("", text: $text)
                            .keyboardType(keyboardType)
                    }
                }
                .focused($isFocused)
                .font(AppTypography.chromeListRow)
                .foregroundStyle(colors.char)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

                if isPassword {
                    Button {
                        isPasswordVisible.toggle()
                    } label: {
                        Image(systemName: isPasswordVisible ? "eye" : "eye.slash")
                            .font(.system(size: AppIconSize.md, weight: .regular))
                            .foregroundStyle(colors.muted)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, AppSpacing.md)
            .frame(height: AppDimens.textFieldHeight)
            .background(
                RoundedRectangle(cornerRadius: AppRadius.md, style: .continuous)
                    .fill(colors.tertiaryFill)
            )
            .overlay(
                RoundedRectangle(cornerRadius: AppRadius.md, style: .continuous)
                    .stroke(isFocused ? colors.tint : Color.clear, lineWidth: 1.5)
            )
            .contentShape(RoundedRectangle(cornerRadius: AppRadius.md, style: .continuous))
            .onTapGesture { isFocused = true }
        }
    }
}

#Preview("App Text Field") {
    struct PreviewHost: View {
        @State private var user = ""
        @State private var pass = "secret123"
        var body: some View {
            VStack(spacing: AppSpacing.lg) {
                TravelTextField(labelKey: "username", text: $user, leadingSystemImage: "person")
                TravelTextField(labelKey: "password", text: $pass, isPassword: true, leadingSystemImage: "lock")
            }
            .padding()
        }
    }
    return PreviewHost().travelingAppTheme()
}
