import Testing
@testable import Keyameleon

private typealias Beat = ExternalChangeStory.Beat
private typealias Frame = ExternalChangeStory.Frame

@Test(
    "The last beat shows where each keyboard's layout ends up",
    arguments: [
        (ExternalChangeResponse.switchBack, Frame(sameKeyboard: .italian, otherKeyboard: .german, pressedKeyboard: nil)),
        (.holdUntilKeyboardChange, Frame(sameKeyboard: .unitedStates, otherKeyboard: .german, pressedKeyboard: nil)),
        (.holdUntilMatch, Frame(sameKeyboard: .unitedStates, otherKeyboard: .unitedStates, pressedKeyboard: nil)),
    ]
)
func externalChangeStoryEndsOnTheOutcome(response: ExternalChangeResponse, outcome: ExternalChangeStory.Frame) {
    #expect(ExternalChangeStory(response: response).frame(at: .result) == outcome)
}

@Test("Every story opens the same way: typing in Italian, then an outside change to U.S.", arguments: ExternalChangeResponse.allCases)
func externalChangeStoryOpensWithTheOutsideChange(response: ExternalChangeResponse) {
    let story = ExternalChangeStory(response: response)

    #expect(story.frame(at: .typingOnSameKeyboard) == Frame(sameKeyboard: .italian, otherKeyboard: nil, pressedKeyboard: .same))
    #expect(story.frame(at: .layoutChanges) == Frame(sameKeyboard: .unitedStates, otherKeyboard: nil, pressedKeyboard: nil))
    #expect(story.motion(of: .same, from: .typingOnSameKeyboard, to: .layoutChanges) == .drop)
}

@Test("Switch back restores the keyboard's layout on the next key press")
func externalChangeStorySwitchBackRestoresOnNextPress() {
    let story = ExternalChangeStory(response: .switchBack)

    #expect(story.frame(at: .typingOnSameKeyboardAgain).sameKeyboard == .italian)
    #expect(story.motion(of: .same, from: .layoutChanges, to: .typingOnSameKeyboardAgain) == .pop)
}

@Test("A hold keeps the new layout on the same keyboard", arguments: [ExternalChangeResponse.holdUntilKeyboardChange, .holdUntilMatch])
func externalChangeStoryHoldKeepsNewLayout(response: ExternalChangeResponse) {
    let story = ExternalChangeStory(response: response)

    #expect(story.frame(at: .typingOnSameKeyboardAgain).sameKeyboard == .unitedStates)
    #expect(story.motion(of: .same, from: .layoutChanges, to: .typingOnSameKeyboardAgain) == .nudge)
}

@Test("Only Until matching keyboard gives the other keyboard the new layout")
func externalChangeStoryOtherKeyboardLayout() {
    let layouts = [ExternalChangeResponse.switchBack, .holdUntilKeyboardChange, .holdUntilMatch].map { response in
        ExternalChangeStory(response: response).frame(at: .typingOnOtherKeyboard).otherKeyboard
    }

    #expect(layouts == [.german, .german, .unitedStates])
    #expect(
        ExternalChangeStory(response: .holdUntilMatch)
            .motion(of: .other, from: .typingOnSameKeyboardAgain, to: .typingOnOtherKeyboard) == .pop
    )
}

@Test("An untyped keyboard and an unchanged badge stay still")
func externalChangeStoryStillBadges() {
    let story = ExternalChangeStory(response: .switchBack)

    #expect(story.motion(of: .other, from: .result, to: .typingOnSameKeyboard) == .still)
    #expect(story.motion(of: .same, from: .result, to: .typingOnSameKeyboard) == .still)
    #expect(story.motion(of: .same, from: .typingOnOtherKeyboard, to: .result) == .still)
    #expect(
        ExternalChangeStory(response: .holdUntilMatch)
            .motion(of: .same, from: .result, to: .typingOnSameKeyboard) == .pop
    )
}

@Test("The beats loop in order and the outcome is held longest")
func externalChangeStoryBeatsLoop() {
    var beat = Beat.typingOnSameKeyboard
    var order: [Beat] = []
    for _ in Beat.allCases {
        order.append(beat)
        beat = beat.next
    }

    #expect(order == Beat.allCases)
    #expect(beat == .typingOnSameKeyboard)
    #expect(Beat.allCases.map(\.duration).max() == Beat.result.duration)
}

@Test("Moving the playhead remembers the beat it left, even when it replays the same beat")
func externalChangeStoryPlayheadMoves() {
    var playhead = ExternalChangeStory.Playhead()
    playhead.move(to: .typingOnSameKeyboard)
    let firstMove = playhead
    playhead.move(to: .typingOnSameKeyboard)

    #expect(firstMove.previousBeat == .result)
    #expect(playhead.previousBeat == .typingOnSameKeyboard)
    #expect(playhead != firstMove)
}
