import SwiftUI
import UIKit

/// iOS-native styled text field.
///
/// Layout:
/// ```
/// LABEL (footnote, semibold, secondary)
/// ┌──────────────────────────────┐
/// │ [icon]  input text       [eye]│
/// └──────────────────────────────┘
/// ```
///
/// The field uses `surfaceVariant` as its filled background so it always
/// reads correctly regardless of the parent container (opaque card,
/// translucent card, or plain screen).
struct AppTextField: View {
    @Environment(\.appColors) private var colors

    let labelKey: LocalizedStringKey
    @Binding var text: String
    var isPassword: Bool = false
    var keyboardType: UIKeyboardType = .default
    var leadingSystemImage: String? = nil

    @State private var isPasswordVisible = false
    @FocusState private var isFocused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            Text(labelKey)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(colors.onSurface)

            HStack(spacing: AppSpacing.sm) {
                if let leadingSystemImage {
                    Image(systemName: leadingSystemImage)
                        .font(.system(size: 18, weight: .regular))
                        .foregroundStyle(isFocused ? colors.primary : colors.onSurfaceVariant)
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
                .font(AppTypography.bodyLarge)
                .foregroundStyle(colors.onSurface)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

                if isPassword {
                    Button {
                        isPasswordVisible.toggle()
                    } label: {
                        Image(systemName: isPasswordVisible ? "eye" : "eye.slash")
                            .font(.system(size: 18, weight: .regular))
                            .foregroundStyle(colors.onSurfaceVariant)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, AppSpacing.md)
            .frame(height: AppDimens.textFieldHeight)
            .background(
                RoundedRectangle(cornerRadius: AppRadius.md, style: .continuous)
                    .fill(colors.surfaceVariant)
            )
            .overlay(
                RoundedRectangle(cornerRadius: AppRadius.md, style: .continuous)
                    .stroke(isFocused ? colors.primary : Color.clear, lineWidth: 1.5)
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
                AppTextField(labelKey: "username", text: $user, leadingSystemImage: "person")
                AppTextField(labelKey: "password", text: $pass, isPassword: true, leadingSystemImage: "lock")
            }
            .padding()
        }
    }
    return PreviewHost().travelingAppTheme()
}
