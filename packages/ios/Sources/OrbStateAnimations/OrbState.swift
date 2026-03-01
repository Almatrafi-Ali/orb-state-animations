import Foundation

public enum OrbState: String, CaseIterable, Sendable {
    case preProcessing = "pre-processing"
    case idle = "idle"
    case processing = "processing"
    case success = "success"
    case failure = "failure"

    public var isLoopState: Bool {
        self == .processing
    }
}
