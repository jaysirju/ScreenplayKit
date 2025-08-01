import XCTest

public struct IsVisible: Question {
    let identifier: String

    public init(_ identifier: String) {
        self.identifier = identifier
    }

    public func answeredBy(_ actor: Actor) -> Bool {
        guard let app = actor.ability(to: UseApp.self)?.app else {
            fatalError("Actor can't UseApp")
        }
        return app.staticTexts[identifier].exists
    }
}