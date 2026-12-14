import SwiftUI

/// One keyboard in a tile: its layout badge above a keyboard symbol and its name.
/// The keyboard being typed on turns accent and dips.
struct ExternalChangeTileKeyboard: View {
    let keyboard: ExternalChangeStory.Keyboard
    let layout: ExternalChangeStory.Layout?
    let isPressed: Bool
    let badgeAnimation: ExternalChangeAnimation
    let pressAnimation: ExternalChangeAnimation
    let tintAnimation: Animation?
    let trigger: Int

    var body: some View {
        VStack(spacing: Theme.ExternalChangeTiles.keyboardPartSpacing) {
            ExternalChangeLayoutBadge(layout: layout)
                .modifier(ExternalChangeAnimationEffect(animation: badgeAnimation, trigger: trigger))

            Image(systemName: "keyboard")
                .font(.title)
                .animation(tintAnimation) { $0.foregroundStyle(tint) }
                .modifier(ExternalChangeAnimationEffect(animation: pressAnimation, trigger: trigger))

            Text(keyboard == .same ? .externalChangeSameKeyboard : .externalChangeOtherKeyboard)
                .font(Theme.Typography.tileLabel)
                .lineLimit(1)
                .animation(tintAnimation) { $0.foregroundStyle(tint) }
        }
    }

    private var tint: Color {
        isPressed ? Theme.accent : Theme.muted
    }
}

#if DEBUG
#Preview("External change tile keyboards") {
    HStack(spacing: Theme.ExternalChangeTiles.keyboardSpacing) {
        ExternalChangeTileKeyboard(
            keyboard: .same,
            layout: .unitedStates,
            isPressed: true,
            badgeAnimation: .still,
            pressAnimation: .still,
            tintAnimation: nil,
            trigger: 0
        )
        ExternalChangeTileKeyboard(
            keyboard: .other,
            layout: nil,
            isPressed: false,
            badgeAnimation: .still,
            pressAnimation: .still,
            tintAnimation: nil,
            trigger: 0
        )
    }
    .padding()
    .background(Theme.surface)
}
#endif
