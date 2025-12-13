//
//  CountryEntity.swift
//  Domain
//
//  Created by Alaa taher on 10/12/2025.
//

public struct CountryEntity: Sendable {

    public let commonName: String
    public let officialName: String
    public let capital: String
    public let currency: String
    public let currencyName: String
    public let currencySymbol: String

    public init(commonName: String,
                officialName: String,
                capital: String,
                currency: String,
                currencyName: String,
                currencySymbol: String) {
        self.commonName = commonName
        self.officialName = officialName
        self.capital = capital
        self.currency = currency
        self.currencyName = currencyName
        self.currencySymbol = currencySymbol
    }
}
