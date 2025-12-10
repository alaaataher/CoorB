//
//  CountryError.swift
//  Domain
//
//  Created by Alaa taher on 10/12/2025.
//

import Foundation

public enum CountryError: Error, Sendable {
    case other(message: String)
    case noCountryFound
    case somethingWentWrong
    case errorParsing
}
