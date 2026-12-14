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
