import Foundation

public struct Country: Identifiable, Equatable, Hashable, Codable {
    public var id: String { officialName.isEmpty ? name : officialName }

    public let name: String
    public let officialName: String
    public let flagPNG: URL?
    public let capital: String?
    public let region: String
    public let subregion: String?
    public let population: Int?
    public let area: Double?
    public let timezones: [String]
    public let currencies: [Currency]
    public let languages: [String]
}
