public protocol Question {
    associatedtype Answer
    func answeredBy(_ actor: Actor) -> Answer
}