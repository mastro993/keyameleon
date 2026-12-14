import SwiftUI

/// The picture in an External Change Response tile: the layout this keyboard and
/// another keyboard type with after an outside change.
struct ExternalChangeTileArt: View {
    let choice: ExternalChangeChoice

    var body: some View {
        HStack(alignment: .top, spacing: Theme.ExternalChangeTiles.keyboardSpacing) {
            ExternalChangeTileKeyboard(title: .externalChangeThisKeyboard, outcome: choice.thisKeyboard)
            ExternalChangeTileKeyboard(title: .externalChangeOtherKeyboard, outcome: choice.otherKeyboard)
        }
        .padding(Theme.ExternalChangeTiles.artPadding)
        .frame(maxWidth: .infinity, minHeight: Theme.ExternalChangeTiles.artHeight)
        .background(Theme.surface, in: .rect(cornerRadius: Theme.ExternalChangeTiles.artRadius))
        .overlay {
            RoundedRectangle(cornerRadius: Theme.ExternalChangeTiles.artRadius)
                .strokeBorder(Theme.border)
        }
        .accessibilityHidden(true)
    }
}

#if DEBUG
#Preview("External change tile art") {
    VStack {
        ForEach(ExternalChangeChoice.all) { choice in
            ExternalChangeTileArt(choice: choice)
        }
    }
    .padding()
    .frame(width: 190)
    .background(Theme.windowBackground)
    .preferredColorScheme(.dark)
}
#endif
