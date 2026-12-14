import SwiftUI

/// Plays an External Change Response tile motion each time `trigger` changes.
struct ExternalChangeAnimationEffect: ViewModifier {
    let animation: ExternalChangeAnimation
    let trigger: Int

    func body(content: Content) -> some View {
        content.keyframeAnimator(initialValue: ExternalChangeAnimation.Pose.rest, trigger: trigger) { view, pose in
            view
                .scaleEffect(pose.scale)
                .offset(y: pose.offsetY)
                .opacity(pose.opacity)
        } keyframes: { _ in
            let settleTime = animation.duration - animation.peakTime

            KeyframeTrack(\.scale) {
                MoveKeyframe(animation.start.scale)
                LinearKeyframe(animation.peak.scale, duration: animation.peakTime, timingCurve: animation.curve)
                LinearKeyframe(1, duration: settleTime, timingCurve: animation.curve)
            }
            KeyframeTrack(\.offsetY) {
                MoveKeyframe(animation.start.offsetY)
                LinearKeyframe(animation.peak.offsetY, duration: animation.peakTime, timingCurve: animation.curve)
                LinearKeyframe(0, duration: settleTime, timingCurve: animation.curve)
            }
            KeyframeTrack(\.opacity) {
                MoveKeyframe(animation.start.opacity)
                LinearKeyframe(animation.peak.opacity, duration: animation.peakTime, timingCurve: animation.curve)
                LinearKeyframe(1, duration: settleTime, timingCurve: animation.curve)
            }
        }
    }
}
