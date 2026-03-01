import XCTest
@testable import EasyMoveResize

final class EasyMoveResizeTests: XCTestCase {

    // MARK: - Preferences: modifier flag parsing

    func testDefaultModifierFlags() {
        // With no stored prefs the default should be Cmd + Ctrl.
        UserDefaults.standard.removeObject(forKey: "ModifierFlags")
        let flags = Preferences.shared.modifierFlags
        XCTAssertTrue(flags.contains(.maskCommand))
        XCTAssertTrue(flags.contains(.maskControl))
    }

    func testModifierFlagsRoundTrip() {
        UserDefaults.standard.removeObject(forKey: "ModifierFlags")
        Preferences.shared.setKey(.alt, enabled: true)
        Preferences.shared.setKey(.cmd, enabled: false)
        Preferences.shared.setKey(.ctrl, enabled: false)

        let flags = Preferences.shared.modifierFlags
        XCTAssertTrue(flags.contains(.maskAlternate))
        XCTAssertFalse(flags.contains(.maskCommand))
        XCTAssertFalse(flags.contains(.maskControl))

        // Clean up.
        Preferences.shared.resetToDefaults()
    }

    func testEnabledKeysDefaultsSet() {
        UserDefaults.standard.removeObject(forKey: "ModifierFlags")
        let keys = Preferences.shared.enabledKeys
        XCTAssertTrue(keys.contains(.cmd))
        XCTAssertTrue(keys.contains(.ctrl))
    }

    func testResetToDefaults() {
        Preferences.shared.setKey(.shift, enabled: true)
        Preferences.shared.resetToDefaults()
        let keys = Preferences.shared.enabledKeys
        XCTAssertTrue(keys.contains(.cmd))
        XCTAssertTrue(keys.contains(.ctrl))
        XCTAssertFalse(keys.contains(.shift))
    }

    // MARK: - MoveResize: singleton

    func testMoveResizeSharedIsSingleton() {
        XCTAssertTrue(MoveResize.shared === MoveResize.shared)
    }

    func testMoveResizeInitialState() {
        let mr = MoveResize.shared
        XCTAssertNil(mr.window)
        XCTAssertEqual(mr.tracking, 0)
    }
}
