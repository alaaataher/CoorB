//
//  MockCountryUseCase.swift
//  Presentation
//
//  Created by Alaa taher on 13/12/2025.
//
import Domain
import Foundation

final class MockCountryUseCase: CountryUseCaseType, @unchecked Sendable {
    
    enum MockError: Error, LocalizedError {
        case generic
        
        var errorDescription: String? {
            "Something went wrong"
        }
    }
    
    var shouldThrowError = false
    var countryToReturn: CountryEntity!
    
    func findCountry(by country: String) async throws -> CountryEntity {
        
        if shouldThrowError {
            throw MockError.generic
        }
        
        return countryToReturn
    }
}
