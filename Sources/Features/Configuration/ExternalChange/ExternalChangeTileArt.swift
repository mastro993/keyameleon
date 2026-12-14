import SwiftUI

/// The picture in an External Change Response tile: two keyboards playing the
/// response's story at the shared playhead.
struct ExternalChangeTileArt: View {
    let story: ExternalChangeStory
    let playhead: ExternalChangeStory.Playhead
    let animates: Bool

    var body: some View {
        let frame = story.frame(at: playhead.beat)

        HStack(spacing: Theme.ExternalChangeTiles.keyboardSpacing) {
            ForEach(ExternalChangeStory.Keyboard.allCases, id: \.self) { keyboard in
                let isPressed = frame.pressedKeyboard == keyboard
                let motion = story.motion(of: keyboard, from: playhead.previousBeat, to: playhead.beat)

                ExternalChangeTileKeyboard(
                    keyboard: keyboard,
                    layout: frame.layout(on: keyboard),
                    isPressed: isPressed,
                    badgeAnimation: animates ? ExternalChangeAnimation(motion) : .still,
                    pressAnimation: animates && isPressed ? .press : .still,
                    tintAnimation: animates ? .easeOut(duration: 0.2) : nil,
                    trigger: playhead.moveCount
                )
            }
        }
        .padding(.vertical, Theme.ExternalChangeTiles.keyboardPartSpacing)
        .frame(maxWidth: .infinity, minHeight: Theme.ExternalChangeTiles.artHeight)
        .background(Theme.surface, in: .rect(cornerRadius: Theme.ExternalChangeTiles.artRadius))
        .overlay {
            RoundedRectangle(cornerRadius: Theme.ExternalChangeTiles.artRadius)
                .strokeBorder(Theme.border)
        }
        .modifier(
            ExternalChangeAnimationEffect(
                animation: animates && playhead.beat == .typingOnSameKeyboard ? .fadeIn : .still,
                trigger: playhead.moveCount
            )
        )
        .accessibilityHidden(true)
    }
}

#if DEBUG
#Preview("External change tile art outcomes") {
    VStack {
        ForEach(ExternalChangeChoice.all) { choice in
            ExternalChangeTileArt(
                story: ExternalChangeStory(response: choice.response),
                playhead: ExternalChangeStory.Playhead(),
                animates: false
            )
        }
    }
    .padding()
    .frame(width: 200)
    .background(Theme.windowBackground)
    .preferredColorScheme(.dark)
}
#endif
