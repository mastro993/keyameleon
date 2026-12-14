import SwiftUI

/// The External Change Response picker: three tiles whose pictures play their
/// stories together in a loop, restarting when one is chosen. With Reduce Motion
/// every tile shows its outcome and stays still.
@MainActor
struct ExternalChangeTiles: View {
    let selection: ExternalChangeResponse
    let select: (ExternalChangeResponse) -> Void

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var playhead = ExternalChangeStory.Playhead()
    @State private var playCount = 0

    var body: some View {
        HStack(alignment: .top, spacing: Theme.ExternalChangeTiles.tileSpacing) {
            ForEach(ExternalChangeChoice.all) { choice in
                ExternalChangeTile(
                    choice: choice,
                    isSelected: choice.response == selection,
                    playhead: playhead,
                    animates: !reduceMotion,
                    action: {
                        select(choice.response)
                        playCount += 1
                    }
                )
            }
        }
        .task(id: playCount) { await play() }
        .onChange(of: reduceMotion) { playCount += 1 }
    }

    private func play() async {
        guard !reduceMotion else {
            playhead.move(to: .result)
            return
        }

        var beat = ExternalChangeStory.Beat.typingOnSameKeyboard
        while true {
            playhead.move(to: beat)
            do {
                try await Task.sleep(for: beat.duration)
            } catch {
                return
            }
            beat = beat.next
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
