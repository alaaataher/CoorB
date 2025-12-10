//
//  CountryUseCase.swift
//  Domain
//
//  Created by Alaa taher on 10/12/2025.
//

public protocol CountryUseCaseType: Sendable {
    func getFindCountry(by name: String) async throws -> CountryEntity
}

public struct CountryUseCase: CountryUseCaseType {
    
    private let repository: CountryRepository
    
    public init(repository: CountryRepository) {
        self.repository = repository
    }

    public func getFindCountry(by name: String) async throws -> CountryEntity {
        try await repository.findCountry(by: name)
    }
}

