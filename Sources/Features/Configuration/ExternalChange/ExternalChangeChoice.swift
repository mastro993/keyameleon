import Foundation

/// One External Change Response tile: its title, the explanation shown while
/// it is selected, and the layout each keyboard types with after an outside change.
struct ExternalChangeChoice: Identifiable, Sendable {
    /// The layout a keyboard types with after an outside change.
    enum Outcome: Sendable {
        /// The Input Source the outside change selected.
        case newLayout
        /// The keyboard's own Keyboard Assignment.
        case assignedLayout
    }

    let response: ExternalChangeResponse
    let title: LocalizedStringResource
    let caption: LocalizedStringResource
    /// The keyboard someone was typing on when the outside change happened.
    let thisKeyboard: Outcome
    let otherKeyboard: Outcome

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
                caption: .externalChangeSwitchBackCaption,
                thisKeyboard: .assignedLayout,
                otherKeyboard: .assignedLayout
            )
        case .holdUntilKeyboardChange:
            ExternalChangeChoice(
                response: .holdUntilKeyboardChange,
                title: .externalChangeHoldUntilKeyboardChange,
                caption: .externalChangeHoldUntilKeyboardChangeCaption,
                thisKeyboard: .newLayout,
                otherKeyboard: .assignedLayout
            )
        case .holdUntilMatch:
            ExternalChangeChoice(
                response: .holdUntilMatch,
                title: .externalChangeHoldUntilMatch,
                caption: .externalChangeHoldUntilMatchCaption,
                thisKeyboard: .newLayout,
                otherKeyboard: .newLayout
            )
        }
    }
}
