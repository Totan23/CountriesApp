import Foundation

actor Debouncer {
    private var task: Task<Void, Never>?
    func schedule(delay: UInt64, _ action: @escaping () async -> Void) {
        task?.cancel()
        task = Task { try? await Task.sleep(nanoseconds: delay); await action() }
    }
}
