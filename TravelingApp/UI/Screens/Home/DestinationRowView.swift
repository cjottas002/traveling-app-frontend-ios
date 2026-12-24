import SwiftUI

struct DestinationRowView: View {
    @Environment(\.appColors) private var colors

    let destination: Destination

    var body: some View {
        HStack(spacing: AppSpacing.md) {
            AsyncImage(url: destination.imageURL) { image in
                image.resizable().scaledToFill()
            } placeholder: {
                colors.bone2
            }
            .frame(width: AppDimens.thumbnailMd, height: AppDimens.thumbnailMd)
            .clipShape(RoundedRectangle(cornerRadius: AppRadius.md, style: .continuous))
            .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                Text(verbatim: destination.name)
                    .font(AppTypography.displayItemTitle)
                    .foregroundStyle(colors.char)
                Text(verbatim: "\(destination.country) · \(destination.category)")
                    .font(AppTypography.monoEyebrowSm)
                    .textCase(.uppercase)
                    .foregroundStyle(colors.muted)
            }
        }
        .padding(.vertical, AppSpacing.xs)
        .accessibilityElement(children: .combine)
    }
}

#Preview("Destination row") {
    DestinationRowView(
        destination: Destination(id: "1", name: "Alpes Suizos", country: "Suiza", category: "mountain", imageURL: nil)
    )
    .padding()
    .travelingAppTheme()
}
