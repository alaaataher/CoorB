//
//  CountryDTO+Mapper.swift
//  Data
//
//  Created by Alaa taher on 10/12/2025.
//
import Domain

extension CountryDTO {
    func toEntity() -> CountryEntity {
        CountryEntity(
            commonName: self.name?.common ?? "N/A",
            officialName: self.name?.official ?? "N/A",
            capital: self.capital?.first ?? "N/A",
            currency: self.currencies?.first?.key ?? "N/A",
            currencyName: self.currencies?.first?.value.name ?? "N/A",
            currencySymbol: self.currencies?.first?.value.symbol ?? "N/A"
        )
    }
}
