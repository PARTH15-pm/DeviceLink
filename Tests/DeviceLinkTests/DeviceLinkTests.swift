import Testing
@testable import DeviceLink

@Test func reconnectsAfterConnectionDrops() {
    var connection = ConnectionStateMachine()
    connection.handle(.connected)
    connection.handle(.connectionLost)
    #expect(connection.state == .retrying)
}

@Test func doesNotReconnectAfterUserDisconnects() {
    var connection = ConnectionStateMachine()
    connection.handle(.connected)
    connection.handle(.userDisconnected)
    connection.handle(.connectionLost)
    #expect(connection.state == .disconnected)
}
