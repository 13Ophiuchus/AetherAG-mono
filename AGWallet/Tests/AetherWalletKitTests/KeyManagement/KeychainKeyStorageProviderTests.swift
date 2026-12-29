#if canImport(Security) && canImport(LocalAuthentication)
import Foundation
import Testing

@testable import AetherWalletKit

// Interactive: requires an entitled host app (keychain-access-groups) and may prompt for
// Touch ID or the device password. Under `swift test` the unsigned runner fails with
// -34018 (errSecMissingEntitlement), so this is skipped unless AG_KEYCHAIN_TESTS=1.
@Suite("KeychainKeyStorageProvider")
struct KeychainKeyStorageProviderTests {
  @Test(
    "a key stored with requiresBiometrics: true can be retrieved",
    .enabled(if: ProcessInfo.processInfo.environment["AG_KEYCHAIN_TESTS"] == "1"))
  func biometricRequestedKeyRoundTrips() throws {
    let provider = KeychainKeyStorageProvider()
    let identifier = "ag.test.\(UUID().uuidString)"
    let key = Data((0..<32).map { UInt8($0) })
    defer { try? provider.deleteKey(for: identifier) }

    try provider.storeKey(key, for: identifier, requiresBiometrics: true)
    #expect(try provider.retrieveKey(for: identifier) == key)
  }
}
#endif
