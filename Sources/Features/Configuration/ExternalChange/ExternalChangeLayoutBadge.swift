import SwiftUI

/// The layout a keyboard types with in a tile: filled blue for the new layout,
/// neutral for a keyboard's own, and a dashed empty slot before anyone types on it.
struct ExternalChangeLayoutBadge: View {
    let layout: ExternalChangeStory.Layout?

    var body: some View {
        // An empty slot keeps a hidden code so it is exactly a badge's size.
        Text(verbatim: layout?.code ?? ExternalChangeStory.Layout.unitedStates.code)
            .font(Theme.Typography.layoutBadge)
            .tracking(0.2)
            .foregroundStyle(layout?.isNew == true ? Theme.textOnAccent : Theme.secondary)
            .opacity(layout == nil ? 0 : 1)
            .fixedSize()
            .padding(.horizontal, Theme.ExternalChangeTiles.badgeInset)
            .frame(minWidth: Theme.ExternalChangeTiles.badgeWidth, minHeight: Theme.ExternalChangeTiles.badgeHeight)
            .background(fill, in: .rect(cornerRadius: Theme.ExternalChangeTiles.badgeRadius))
            .overlay {
                if layout == nil {
                    RoundedRectangle(cornerRadius: Theme.ExternalChangeTiles.badgeRadius)
                        .strokeBorder(Theme.track, style: StrokeStyle(lineWidth: 1, dash: [3, 2]))
                }
            }
    }

    private var fill: Color {
        switch layout {
        case nil: .clear
        case let layout?: layout.isNew ? Theme.button : Theme.chip
        }
    }
}

#if DEBUG
#Preview("Layout badges") {
    HStack {
        ExternalChangeLayoutBadge(layout: .italian)
        ExternalChangeLayoutBadge(layout: .unitedStates)
        ExternalChangeLayoutBadge(layout: nil)
    }
    .padding()
    .background(Theme.surface)
}
#endif
