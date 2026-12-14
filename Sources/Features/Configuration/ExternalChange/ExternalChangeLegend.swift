import SwiftUI

/// The key to the tile badges' colors, shown beside the section title.
/// Hidden from VoiceOver with the pictures it explains.
struct ExternalChangeLegend: View {
    var body: some View {
        HStack(spacing: Theme.ExternalChangeTiles.legendSpacing) {
            ExternalChangeLegendItem(title: .externalChangeLegendNewLayout, fill: Theme.button, edge: Theme.button)
            ExternalChangeLegendItem(title: .externalChangeLegendKeyboardLayout, fill: Theme.chip, edge: Theme.track)
        }
        .font(Theme.Typography.subheadline)
        .foregroundStyle(Theme.secondary)
        .accessibilityHidden(true)
    }
}

private struct ExternalChangeLegendItem: View {
    let title: LocalizedStringResource
    let fill: Color
    let edge: Color

    var body: some View {
        HStack(spacing: Theme.ExternalChangeTiles.legendItemSpacing) {
            RoundedRectangle(cornerRadius: Theme.ExternalChangeTiles.legendSwatchRadius)
                .fill(fill)
                .strokeBorder(edge)
                .frame(
                    width: Theme.ExternalChangeTiles.legendSwatchSize,
                    height: Theme.ExternalChangeTiles.legendSwatchSize
                )
            Text(title)
        }
    }
}

#if DEBUG
#Preview("External change legend") {
    ExternalChangeLegend()
        .padding()
        .background(Theme.contentBackground)
}
#endif
