//
//  CountryEntity+Mapper.swift
//  Presentation
//
//  Created by Alaa taher on 11/12/2025.
//
import Domain
import Foundation

extension CountryEntity {
    func toUIModel() -> CountryUIModel {
        CountryUIModel(
            id: UUID(),
            name: self.commonName,
            capital: self.capital,
            currency: "Currency: \(self.currency) - \(self.currencyName) (\(self.currencySymbol))"
        )
    }
}
