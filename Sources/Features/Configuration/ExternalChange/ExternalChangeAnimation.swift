import SwiftUI

/// One short motion in an External Change Response tile: jump to `start`,
/// ease to `peak`, then settle at rest by `duration`.
struct ExternalChangeAnimation: Sendable {
    struct Pose: Sendable {
        var scale = 1.0
        var offsetY = 0.0
        var opacity = 1.0

        static let rest = Pose()
    }

    let start: Pose
    let peak: Pose
    let peakTime: TimeInterval
    let duration: TimeInterval
    let curve: UnitCurve

    static let still = Self(start: .rest, peak: .rest, peakTime: 0, duration: 0, curve: .linear)

    /// The outside change lands on a badge from above.
    static let drop = Self(
        start: Pose(offsetY: -18, opacity: 0),
        peak: Pose(offsetY: 2),
        peakTime: 0.325,
        duration: 0.5,
        curve: .bezier(startControlPoint: UnitPoint(x: 0.2, y: 0.8), endControlPoint: UnitPoint(x: 0.2, y: 1))
    )

    /// A badge's layout changes.
    static let pop = Self(
        start: Pose(scale: 0.4, opacity: 0),
        peak: Pose(scale: 1.14),
        peakTime: 0.238,
        duration: 0.34,
        curve: .easeOut
    )

    /// A badge keeps the new layout although its keyboard typed again.
    static let nudge = Self(start: .rest, peak: Pose(scale: 1.18), peakTime: 0.18, duration: 0.4, curve: .easeOut)

    /// A keyboard symbol is typed on.
    static let press = Self(
        start: .rest,
        peak: Pose(scale: 0.84, offsetY: 1),
        peakTime: 0.096,
        duration: 0.32,
        curve: .easeOut
    )

    /// The tile picture comes back as the story starts over.
    static let fadeIn = Self(start: Pose(opacity: 0.25), peak: .rest, peakTime: 0.35, duration: 0.35, curve: .easeOut)

    init(_ motion: ExternalChangeStory.Motion) {
        self = switch motion {
        case .still: .still
        case .drop: .drop
        case .pop: .pop
        case .nudge: .nudge
        }
    }

    private init(start: Pose, peak: Pose, peakTime: TimeInterval, duration: TimeInterval, curve: UnitCurve) {
        self.start = start
        self.peak = peak
        self.peakTime = peakTime
        self.duration = duration
        self.curve = curve
    }
}
