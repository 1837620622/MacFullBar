import XCTest
import Foundation
@testable import BatteryCore

final class NativeChargeClaimTests: XCTestCase {
    func testRestoresOriginalAfterRepeatedWrites() {
        let first = NativeChargeClaim.acquiring(current: 90, target: 80, previous: nil)
        let next = NativeChargeClaim.acquiring(current: 80, target: 85, previous: first)
        XCTAssertEqual(next.restoreTarget(current: 85), 90)
    }

    func testDoesNotOverwriteExternalChanges() {
        let claim = NativeChargeClaim(original: 90, applied: 80)
        XCTAssertNil(claim.restoreTarget(current: 95))
        let next = NativeChargeClaim.acquiring(current: 95, target: 80, previous: claim)
        XCTAssertEqual(next.restoreTarget(current: 80), 95)
    }

    func testNoWriteWhenAlreadyOriginal() {
        XCTAssertNil(NativeChargeClaim(original: 100, applied: 100).restoreTarget(current: 100))
    }

    func testClaimSurvivesRestart() throws {
        let claim = NativeChargeClaim(original: 85, applied: 80)
        let decoded = try JSONDecoder().decode(NativeChargeClaim.self, from: JSONEncoder().encode(claim))
        XCTAssertEqual(decoded.restoreTarget(current: 80), 85)
    }
}
