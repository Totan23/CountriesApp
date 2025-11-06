import Foundation

struct CountryDTO: Decodable {
    struct Name: Decodable { let common: String?; let official: String? }
    struct Flags: Decodable { let png: String? }
    struct CurrencyDTO: Decodable { let name: String?; let symbol: String? }
    
    let name: Name?
    let flags: Flags?
    let capital: [String]?
    let region: String?
    let subregion: String?
    let population: Int?
    let area: Double?
    let timezones: [String]?
    let currencies: [String: CurrencyDTO]?
    let languages: [String: String]?
}
