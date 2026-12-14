import SwiftUI

/// The External Change Response picker: three tiles side by side, each picturing
/// which layout this keyboard and another keyboard type with after an outside change.
struct ExternalChangeTiles: View {
    let selection: ExternalChangeResponse
    let select: (ExternalChangeResponse) -> Void

    var body: some View {
        HStack(alignment: .top, spacing: Theme.ExternalChangeTiles.tileSpacing) {
            ForEach(ExternalChangeChoice.all) { choice in
                ExternalChangeTile(
                    choice: choice,
                    isSelected: choice.response == selection,
                    action: { select(choice.response) }
                )
            }
        }
    }
}

#if DEBUG
#Preview("External change tiles") {
    @Previewable @State var selection = ExternalChangeResponse.switchBack

    ExternalChangeTiles(selection: selection, select: { selection = $0 })
        .padding()
        .frame(width: 560)
        .background(Theme.windowBackground)
}
#endif
