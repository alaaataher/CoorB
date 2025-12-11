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

extension CountryError: LocalizedError {
    public var errorDescription: String? {
        switch self {
        case .other(let message):
            return message
        case .noCountryFound:
            return "No country found with the provided name."
        case .somethingWentWrong:
            return "Something went wrong. Please try again later."
        case .errorParsing:
            return "Error parsing the country data."
        }
    }
}
