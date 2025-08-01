import XCTest

public struct LaunchApp: Task {
    public init() {}

    public func performAs(_ actor: Actor) {
        guard let app = actor.ability(to: UseApp.self)?.app else {
            fatalError("Actor can't UseApp")
        }
        app.launch()
    }
}