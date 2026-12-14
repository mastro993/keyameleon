import Foundation

/// One External Change Response tile: its title, the explanation shown while
/// it is selected, and the layout each keyboard types with after an outside change.
///
/// The tiles share one example: this keyboard is assigned Italian, the other
/// keyboard German, and the outside change selects U.S.
struct ExternalChangeChoice: Identifiable, Sendable {
    enum Layout: Sendable {
        case italian
        case unitedStates
        case german

        /// The badge text, as the menu bar shows a locale code.
        var code: String {
            switch self {
            case .italian: "IT"
            case .unitedStates: "US"
            case .german: "DE"
            }
        }

        /// Whether this is the layout the outside change selected.
        var isNew: Bool { self == .unitedStates }
    }

    let response: ExternalChangeResponse
    let title: LocalizedStringResource
    let caption: LocalizedStringResource
    /// The keyboard someone was typing on when the outside change happened.
    let thisKeyboard: Layout
    let otherKeyboard: Layout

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
                thisKeyboard: .italian,
                otherKeyboard: .german
            )
        case .holdUntilKeyboardChange:
            ExternalChangeChoice(
                response: .holdUntilKeyboardChange,
                title: .externalChangeHoldUntilKeyboardChange,
                caption: .externalChangeHoldUntilKeyboardChangeCaption,
                thisKeyboard: .unitedStates,
                otherKeyboard: .german
            )
        case .holdUntilMatch:
            ExternalChangeChoice(
                response: .holdUntilMatch,
                title: .externalChangeHoldUntilMatch,
                caption: .externalChangeHoldUntilMatchCaption,
                thisKeyboard: .unitedStates,
                otherKeyboard: .unitedStates
            )
        }
    }
}
