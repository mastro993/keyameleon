import SwiftUI

/// The layout a keyboard types with in a tile, as a locale code: filled accent
/// for the layout the outside change selected, neutral for a keyboard's own.
struct ExternalChangeLayoutBadge: View {
    let layout: ExternalChangeChoice.Layout

    var body: some View {
        Text(verbatim: layout.code)
            .font(Theme.Typography.layoutBadge)
            .foregroundStyle(layout.isNew ? Theme.textOnAccent : Theme.secondary)
            .fixedSize()
            .padding(.horizontal, Theme.ExternalChangeTiles.badgeInset)
            .frame(minWidth: Theme.ExternalChangeTiles.badgeWidth, minHeight: Theme.ExternalChangeTiles.badgeHeight)
            .background(
                layout.isNew ? Theme.button : Theme.chip,
                in: .rect(cornerRadius: Theme.ExternalChangeTiles.badgeRadius)
            )
    }
}

#if DEBUG
#Preview("Layout badges") {
    HStack {
        ExternalChangeLayoutBadge(layout: .italian)
        ExternalChangeLayoutBadge(layout: .unitedStates)
        ExternalChangeLayoutBadge(layout: .german)
    }
    .padding()
    .background(Theme.surface)
}
#endif
