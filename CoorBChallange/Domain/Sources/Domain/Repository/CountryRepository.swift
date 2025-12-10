//
//  CountryRepository.swift
//  Domain
//
//  Created by Alaa taher on 10/12/2025.
//

public protocol CountryRepository: Sendable {
    func findCountry(by countryName: String) async throws -> CountryEntity
}
