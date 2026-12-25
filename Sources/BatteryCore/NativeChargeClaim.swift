import Foundation

/// The app may restore only a limit it actually took ownership of.
/// External changes become the new baseline; unknown previous settings are never invented.
public struct NativeChargeClaim: Codable, Equatable, Sendable {
    public let original: Int
    public let applied: Int

    public init(original: Int, applied: Int) {
        self.original = original
        self.applied = applied
    }

    public static func acquiring(current: Int, target: Int, previous: Self?) -> Self {
        let original = previous.flatMap { $0.applied == current ? $0.original : nil } ?? current
        return Self(original: original, applied: target)
    }

    public func restoreTarget(current: Int) -> Int? {
        current == applied && current != original ? original : nil
    }
}
