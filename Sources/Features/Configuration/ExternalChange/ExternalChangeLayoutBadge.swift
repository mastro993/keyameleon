import SwiftUI

/// The layout a keyboard types with in a tile: a filled accent `New` badge for
/// the Input Source the outside change selected, a neutral `Assigned` badge for
/// the keyboard's own.
struct ExternalChangeLayoutBadge: View {
    let outcome: ExternalChangeChoice.Outcome

    var body: some View {
        Text(outcome == .newLayout ? .externalChangeNewLayoutBadge : .externalChangeAssignedLayoutBadge)
            .font(Theme.Typography.layoutBadge)
            .foregroundStyle(outcome == .newLayout ? Theme.textOnAccent : Theme.secondary)
            .lineLimit(1)
            .minimumScaleFactor(0.8)
            .padding(.horizontal, Theme.ExternalChangeTiles.badgeInset)
            .frame(minWidth: Theme.ExternalChangeTiles.badgeWidth, minHeight: Theme.ExternalChangeTiles.badgeHeight)
            .background(
                outcome == .newLayout ? Theme.button : Theme.chip,
                in: .rect(cornerRadius: Theme.ExternalChangeTiles.badgeRadius)
            )
    }
}

#if DEBUG
#Preview("Layout badges") {
    HStack {
        ExternalChangeLayoutBadge(outcome: .newLayout)
        ExternalChangeLayoutBadge(outcome: .assignedLayout)
    }
    .padding()
    .background(Theme.surface)
}
#endif
