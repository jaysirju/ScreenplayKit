import XCTest

public struct Tap: Interaction {
    let identifier: String

    public init(_ identifier: String) {
        self.identifier = identifier
    }

    public func performAs(_ actor: Actor) {
        guard let app = actor.ability(to: UseApp.self)?.app else {
            fatalError("Actor can't UseApp")
        }
        app.buttons[identifier].tap()
    }
}