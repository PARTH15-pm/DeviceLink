// The Swift Programming Language
// https://docs.swift.org/swift-book

public enum ConnectionState: Equatable, Sendable {
    case idle, connected, retrying, disconnected
}

public enum ConnectionEvent: Sendable {
    case connected, connectionLost, userDisconnected
}

public struct ConnectionStateMachine: Sendable {
    public private(set) var state: ConnectionState = .idle

    public init() {}

    public mutating func handle(_ event: ConnectionEvent) {
        switch event {
        case .connected:
            state = .connected
        case .connectionLost:
            if state == .connected { state = .disconnected }
        case .userDisconnected:
            state = .disconnected
        }
    }
}
