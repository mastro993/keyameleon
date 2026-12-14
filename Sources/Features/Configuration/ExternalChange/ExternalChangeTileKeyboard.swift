import SwiftUI

/// One keyboard in a tile: the layout it types with above a keyboard symbol and its name.
struct ExternalChangeTileKeyboard: View {
    let title: LocalizedStringResource
    let layout: ExternalChangeChoice.Layout

    var body: some View {
        VStack(spacing: Theme.ExternalChangeTiles.keyboardPartSpacing) {
            ExternalChangeLayoutBadge(layout: layout)

            Image(systemName: "keyboard")
                .font(.title)
                .foregroundStyle(Theme.muted)

            Text(title)
                .font(Theme.Typography.tileLabel)
                .foregroundStyle(Theme.muted)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity)
    }
}

#if DEBUG
#Preview("External change tile keyboards") {
    HStack(spacing: Theme.ExternalChangeTiles.keyboardSpacing) {
        ExternalChangeTileKeyboard(title: .externalChangeThisKeyboard, layout: .unitedStates)
        ExternalChangeTileKeyboard(title: .externalChangeOtherKeyboard, layout: .german)
    }
    .padding()
    .frame(width: 180)
    .background(Theme.surface)
}
#endif
