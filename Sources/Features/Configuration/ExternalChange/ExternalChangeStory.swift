import Foundation

/// The example each External Change Response tile plays.
///
/// Someone types on a keyboard set to Italian, an outside change switches to
/// U.S., then they type on that keyboard again and on another keyboard set to
/// German. Each keyboard's badge shows the layout it types with; the last beat
/// is the outcome, and the only frame shown with Reduce Motion.
struct ExternalChangeStory: Sendable {
    let response: ExternalChangeResponse

    func frame(at beat: Beat) -> Frame {
        let sameAfterChange: Layout = response == .switchBack ? .italian : .unitedStates
        let otherAfterChange: Layout = response == .holdUntilMatch ? .unitedStates : .german

        return switch beat {
        case .typingOnSameKeyboard:
            Frame(sameKeyboard: .italian, otherKeyboard: nil, pressedKeyboard: .same)
        case .layoutChanges:
            Frame(sameKeyboard: .unitedStates, otherKeyboard: nil, pressedKeyboard: nil)
        case .typingOnSameKeyboardAgain:
            Frame(sameKeyboard: sameAfterChange, otherKeyboard: nil, pressedKeyboard: .same)
        case .typingOnOtherKeyboard:
            Frame(sameKeyboard: sameAfterChange, otherKeyboard: otherAfterChange, pressedKeyboard: .other)
        case .result:
            Frame(sameKeyboard: sameAfterChange, otherKeyboard: otherAfterChange, pressedKeyboard: nil)
        }
    }

    /// How a keyboard's badge moves when the story steps from `previous` to `beat`:
    /// the outside change drops in, any other new layout pops in, and a held new
    /// layout nudges when its keyboard types again.
    func motion(of keyboard: Keyboard, from previous: Beat, to beat: Beat) -> Motion {
        guard let layout = frame(at: beat).layout(on: keyboard) else {
            return .still
        }
        if layout != frame(at: previous).layout(on: keyboard) {
            return beat == .layoutChanges ? .drop : .pop
        }
        if beat == .typingOnSameKeyboardAgain, keyboard == .same, layout.isNew {
            return .nudge
        }
        return .still
    }

    enum Beat: CaseIterable, Sendable {
        case typingOnSameKeyboard
        case layoutChanges
        case typingOnSameKeyboardAgain
        case typingOnOtherKeyboard
        case result

        var duration: Duration {
            switch self {
            case .typingOnSameKeyboard: .milliseconds(1100)
            case .layoutChanges: .milliseconds(1300)
            case .typingOnSameKeyboardAgain: .milliseconds(1500)
            case .typingOnOtherKeyboard: .milliseconds(1300)
            case .result: .milliseconds(2600)
            }
        }

        /// The beat after this one; the outcome loops back to the start.
        var next: Beat {
            let beats = Self.allCases
            let index = beats.firstIndex(of: self) ?? beats.startIndex
            return beats[(index + 1) % beats.count]
        }
    }

    enum Keyboard: CaseIterable, Sendable {
        /// The keyboard someone types on when the outside change happens.
        case same
        case other
    }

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

        /// Whether this is the layout the outside change switched to.
        var isNew: Bool { self == .unitedStates }
    }

    enum Motion: Sendable {
        case still
        case drop
        case pop
        case nudge
    }

    struct Frame: Equatable, Sendable {
        /// `nil` until someone types on that keyboard.
        let sameKeyboard: Layout?
        let otherKeyboard: Layout?
        let pressedKeyboard: Keyboard?

        func layout(on keyboard: Keyboard) -> Layout? {
            switch keyboard {
            case .same: sameKeyboard
            case .other: otherKeyboard
            }
        }
    }

    /// The beat every tile shows, shared so the tiles play in sync.
    struct Playhead: Equatable, Sendable {
        private(set) var beat = Beat.result
        private(set) var previousBeat = Beat.result
        /// Changes on every move, so replaying the same beat still restarts its motion.
        private(set) var moveCount = 0

        mutating func move(to beat: Beat) {
            previousBeat = self.beat
            self.beat = beat
            moveCount += 1
        }
    }
}
