import Foundation

/// The Settings copy for one External Change Response tile: its title and the
/// one-line explanation shown while it is selected.
struct ExternalChangeChoice: Identifiable, Sendable {
    let response: ExternalChangeResponse
    let title: LocalizedStringResource
    let caption: LocalizedStringResource

    var id: ExternalChangeResponse { response }

    /// The display order, from the shortest hold to the longest: Switch back,
    /// Until another keyboard, Until matching keyboard. The first response is the default.
    static let all = [ExternalChangeResponse.switchBack, .holdUntilKeyboardChange, .holdUntilMatch]
        .map(Self.choice(for:))

    static func choice(for response: ExternalChangeResponse) -> ExternalChangeChoice {
        switch response {
        case .switchBack:
            ExternalChangeChoice(
                response: .switchBack,
                title: .externalChangeSwitchBack,
                caption: .externalChangeSwitchBackCaption
            )
        case .holdUntilMatch:
            ExternalChangeChoice(
                response: .holdUntilMatch,
                title: .externalChangeHoldUntilMatch,
                caption: .externalChangeHoldUntilMatchCaption
            )
        case .holdUntilKeyboardChange:
            ExternalChangeChoice(
                response: .holdUntilKeyboardChange,
                title: .externalChangeHoldUntilKeyboardChange,
                caption: .externalChangeHoldUntilKeyboardChangeCaption
            )
        }
    }
}
