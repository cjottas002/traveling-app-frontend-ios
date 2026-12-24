import SwiftUI

struct HomeScreen: View {
    @Environment(AppRouter.self) private var router
    @Environment(\.appColors) private var colors
    @State private var viewModel: HomeViewModel

    init(viewModel: HomeViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        List {
            header
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)

            if viewModel.hasFailed, !viewModel.destinations.isEmpty {
                Text("destinations_failed")
                    .font(AppTypography.chromeHelp)
                    .foregroundStyle(colors.destructive)
                    .listRowSeparator(.hidden)
                    .listRowBackground(Color.clear)
            }

            ForEach(viewModel.destinations) { destination in
                DestinationRowView(destination: destination)
                    .listRowBackground(Color.clear)
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .background(colors.paper)
        .refreshable { await viewModel.load() }
        .overlay { placeholder }
        .task { await viewModel.load() }
        .alert("session_expired", isPresented: $viewModel.isSessionExpired) {
            Button("login") { router.go(to: .login) }
        }
    }

    private var header: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                Text(verbatim: viewModel.username)
                    .font(AppTypography.chromeGreeting)
                    .foregroundStyle(colors.muted)
                Text("destinations_title")
                    .font(AppTypography.displayLargeTitle)
                    .tracking(AppTracking.displayTight)
                    .foregroundStyle(colors.char)
                    .accessibilityAddTraits(.isHeader)
            }
            Spacer()
            Button {
                viewModel.logout()
                router.go(to: .login)
            } label: {
                Image(systemName: "rectangle.portrait.and.arrow.right")
                    .font(.system(size: AppIconSize.md))
                    .foregroundStyle(colors.tint)
                    .frame(width: AppDimens.minTouchTarget, height: AppDimens.minTouchTarget)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel("logout")
        }
        .padding(.vertical, AppSpacing.sm)
    }

    /// Ocupa el centro solo mientras no hay destinos que mostrar.
    @ViewBuilder
    private var placeholder: some View {
        if viewModel.destinations.isEmpty {
            if viewModel.isLoading {
                ProgressView()
            } else if viewModel.hasFailed {
                ContentUnavailableView {
                    Label("destinations_failed", systemImage: "wifi.exclamationmark")
                } actions: {
                    Button("retry") {
                        Task { await viewModel.load() }
                    }
                }
            } else if viewModel.isEmpty {
                ContentUnavailableView("destinations_empty", systemImage: "airplane")
            }
        }
    }
}

#Preview("Home") {
    HomeScreen(viewModel: AppDependencies().makeHomeViewModel())
        .environment(AppRouter())
        .travelingAppTheme()
}
