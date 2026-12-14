import SwiftUI

/// One selectable External Change Response: its animated picture above its title.
@MainActor
struct ExternalChangeTile: View {
    let choice: ExternalChangeChoice
    let isSelected: Bool
    let playhead: ExternalChangeStory.Playhead
    let animates: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: Theme.ExternalChangeTiles.titleSpacing) {
                ExternalChangeTileArt(
                    story: ExternalChangeStory(response: choice.response),
                    playhead: playhead,
                    animates: animates
                )
                .overlay {
                    if isSelected {
                        ExternalChangeTileSelection()
                    }
                }

                Text(choice.title)
                    .font(Theme.Typography.caption)
                    .fontWeight(isSelected ? .semibold : .regular)
                    .foregroundStyle(Theme.primary)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(choice.title))
        .accessibilityHint(Text(choice.caption))
        .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : [.isButton])
    }
}

/// The accent ring outside the selected tile's picture.
private struct ExternalChangeTileSelection: View {
    var body: some View {
        let width = Theme.ExternalChangeTiles.selectionWidth
        let outset = Theme.ExternalChangeTiles.selectionGap + width / 2

        RoundedRectangle(cornerRadius: Theme.ExternalChangeTiles.artRadius + outset)
            .stroke(Theme.accent, lineWidth: width)
            .padding(-outset)
    }
}

#if DEBUG
#Preview("External change tile selected") {
    ExternalChangeTile(
        choice: .choice(for: .holdUntilMatch),
        isSelected: true,
        playhead: ExternalChangeStory.Playhead(),
        animates: false,
        action: {}
    )
    .padding()
    .frame(width: 200)
    .background(Theme.windowBackground)
}
#endif
