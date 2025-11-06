import Foundation

public struct Currency: Equatable, Hashable, Codable {
    public let code: String
    public let name: String
    public let symbol: String?
}
