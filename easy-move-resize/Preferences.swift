import Foundation
import CoreGraphics

private let modifierFlagsKey = "ModifierFlags"
private let useMouseMoveKey = "UseMouseMove"

enum ModifierKey: String, CaseIterable {
    case ctrl  = "CTRL"
    case shift = "SHIFT"
    case caps  = "CAPS"
    case alt   = "ALT"
    case cmd   = "CMD"

    var eventFlag: CGEventFlags {
        switch self {
        case .ctrl:  return .maskControl
        case .shift: return .maskShift
        case .caps:  return .maskAlphaShift
        case .alt:   return .maskAlternate
        case .cmd:   return .maskCommand
        }
    }
}

final class Preferences {
    static let shared = Preferences()
    private init() {}

    private var defaults: UserDefaults { .standard }

    var modifierFlags: CGEventFlags {
        guard let str = defaults.string(forKey: modifierFlagsKey) else {
            return [.maskCommand, .maskControl]
        }
        return flags(from: str)
    }

    var useMouseMove: Bool {
        get { defaults.bool(forKey: useMouseMoveKey) }
        set { defaults.set(newValue, forKey: useMouseMoveKey) }
    }

    var enabledKeys: Set<ModifierKey> {
        guard let str = defaults.string(forKey: modifierFlagsKey) else {
            return [.cmd, .ctrl]
        }
        return keySet(from: str)
    }

    func setKey(_ key: ModifierKey, enabled: Bool) {
        var current = enabledKeys
        if enabled {
            current.insert(key)
        } else {
            current.remove(key)
        }
        let str = current.map(\.rawValue).joined(separator: ",")
        defaults.set(str, forKey: modifierFlagsKey)
    }

    func resetToDefaults() {
        defaults.removeObject(forKey: modifierFlagsKey)
    }

    // MARK: - Private

    private func keySet(from str: String) -> Set<ModifierKey> {
        let normalized = str.uppercased().replacingOccurrences(of: " ", with: "")
        return Set(normalized.split(separator: ",").compactMap { ModifierKey(rawValue: String($0)) })
    }

    private func flags(from str: String) -> CGEventFlags {
        keySet(from: str).reduce(into: CGEventFlags()) { $0.insert($1.eventFlag) }
    }
}
