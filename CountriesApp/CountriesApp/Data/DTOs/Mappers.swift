import Foundation

extension Country {
    static func from(dto: CountryDTO) -> Country {
        let currencies: [Currency] = (dto.currencies ?? [:]).map { key, val in
            Currency(code: key, name: val.name ?? key, symbol: val.symbol)
        }.sorted { $0.code < $1.code }

        let languages = (dto.languages ?? [:]).map { $0.value }.sorted()
        let nameCommon  = dto.name?.common ?? dto.name?.official ?? "Unknown"
        let official    = dto.name?.official ?? nameCommon

        return Country(
            name: nameCommon,
            officialName: official,
            flagPNG: URL(string: dto.flags?.png ?? ""),
            capital: dto.capital?.first,
            region: dto.region ?? "",
            subregion: dto.subregion,
            population: dto.population,
            area: dto.area,
            timezones: dto.timezones ?? [],
            currencies: currencies,
            languages: languages
        )
    }
}
