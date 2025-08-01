import Foundation

public class Actor {
    public let name: String
    private var abilities: [String: Ability] = [:]

    public init(name: String) {
        self.name = name
    }

    public func can(_ ability: Ability) {
        abilities[String(describing: type(of: ability))] = ability
    }

    public func ability<T: Ability>(to type: T.Type) -> T? {
        return abilities[String(describing: type)] as? T
    }

    public func attemptsTo(_ tasks: Task...) {
        tasks.forEach { $0.performAs(self) }
    }

    public func asks<T: Question>(_ question: T) -> T.Answer {
        return question.answeredBy(self)
    }
}