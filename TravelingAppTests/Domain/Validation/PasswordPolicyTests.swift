import Testing
@testable import TravelingApp

@MainActor
struct PasswordPolicyTests {

    @Test(arguments: [
        ("Admin123", true),
        ("Admin12", false),
        ("admin123", false),
        ("ADMIN123", false),
        ("Administrador", false),
    ])
    func followsTheRulesOfTheApi(password: String, isAccepted: Bool) {
        #expect(PasswordPolicy.accepts(password) == isAccepted)
    }
}
