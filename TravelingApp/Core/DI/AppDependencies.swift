import Foundation

/// Une los contratos de `Domain` con sus implementaciones de `Data`.
struct AppDependencies {
    private let authRepository: AuthRepository
    private let sessionRepository: SessionRepository

    init(
        authRepository: AuthRepository = AuthRepositoryImpl(client: APIClient(baseURL: BackendConfiguration.baseURL())),
        sessionRepository: SessionRepository = SessionRepositoryImpl()
    ) {
        self.authRepository = authRepository
        self.sessionRepository = sessionRepository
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
        HomeViewModel(restoreSession: restoreSession, logout: LogoutUseCase(sessionRepository: sessionRepository))
    }
}
