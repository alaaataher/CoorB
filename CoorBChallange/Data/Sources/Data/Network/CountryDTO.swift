//
//  CountryDto.swift
//  Data
//
//  Created by Alaa taher on 10/12/2025.
//

public struct CountryDTO: Decodable, Sendable {
    let name: CountryNameDTO?
    let capital: [String]?
    let currencies: [String: Currency]?
}

public struct CountryNameDTO: Decodable, Sendable {
    let common, official: String?
}

public struct Currency: Decodable, Sendable {
    let symbol: String?
    let name: String?
}
