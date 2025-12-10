//
//  CountryError.swift
//  Data
//
//  Created by Alaa taher on 10/12/2025.
//

import Domain

extension ApiError {
    func mapper() -> CountryError {
        switch self {
        case .unableToDecode:
            return .errorParsing
        case .invalidResponse, .badRequest:
            return .somethingWentWrong
        case .other(let message):
            return .other(message: message)
        }
    }
}

