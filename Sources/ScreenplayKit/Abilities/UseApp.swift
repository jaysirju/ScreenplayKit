import XCTest

public class UseApp: Ability {
    public let app: XCUIApplication

    public init(app: XCUIApplication) {
        self.app = app
    }
}