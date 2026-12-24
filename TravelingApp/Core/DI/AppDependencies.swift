import Foundation

/// Une los contratos de `Domain` con sus implementaciones de `Data`.
struct AppDependencies {
    private let authRepository: AuthRepository
    private let sessionRepository: SessionRepository
    private let destinationRepository: DestinationRepository

    init() {
        let client = APIClient(baseURL: BackendConfiguration.baseURL())
        sessionRepository = SessionRepositoryImpl()
        authRepository = AuthRepositoryImpl(client: client)
        destinationRepository = DestinationRepositoryImpl(client: client, sessionRepository: sessionRepository)
    }

    var restoreSession: RestoreSessionUseCase {
        RestoreSessionUseCase(sessionRepository: sessionRepository)
    }

    func makeAuthViewModel() -> AuthViewModel {
        AuthViewModel(
            login: LoginUseCase(authRepository: authRepository, sessionRepository: sessionRepository),
            register: RegisterUseCase(authRepository: authRepository)
        )
    }

    func makeHomeViewModel() -> HomeViewModel {
        HomeViewModel(
            restoreSession: restoreSession,
            listDestinations: ListDestinationsUseCase(
                destinationRepository: destinationRepository,
                sessionRepository: sessionRepository
            ),
            logout: LogoutUseCase(sessionRepository: sessionRepository)
        )
    }
}
