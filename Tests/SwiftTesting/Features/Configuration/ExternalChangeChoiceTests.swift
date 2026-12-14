import Testing
@testable import Keyameleon

@Test("The tiles run from the shortest hold to the longest, one per External Change Response")
func externalChangeChoicesCoverEveryResponse() {
    let order = ExternalChangeChoice.all.map(\.response)

    #expect(order == [.switchBack, .holdUntilKeyboardChange, .holdUntilMatch])
    #expect(Set(order) == Set(ExternalChangeResponse.allCases))
}

@Test("Each External Change Response maps to its own tile")
func externalChangeChoiceLookupMatchesResponse() {
    for response in ExternalChangeResponse.allCases {
        #expect(ExternalChangeChoice.choice(for: response).response == response)
    }
}

@Test(
    "Each tile shows which layout this keyboard and another keyboard type with after an outside change",
    arguments: [
        (ExternalChangeResponse.switchBack, ExternalChangeChoice.Outcome.assignedLayout, ExternalChangeChoice.Outcome.assignedLayout),
        (.holdUntilKeyboardChange, .newLayout, .assignedLayout),
        (.holdUntilMatch, .newLayout, .newLayout),
    ]
)
func externalChangeChoiceOutcomes(
    response: ExternalChangeResponse,
    thisKeyboard: ExternalChangeChoice.Outcome,
    otherKeyboard: ExternalChangeChoice.Outcome
) {
    let choice = ExternalChangeChoice.choice(for: response)

    #expect(choice.thisKeyboard == thisKeyboard)
    #expect(choice.otherKeyboard == otherKeyboard)
}
