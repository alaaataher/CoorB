//
//  CountryRepositoryImplementation.swift
//  Data
//
//  Created by Alaa taher on 10/12/2025.
//
import Domain

public actor CountryRepositoryImplementation: CountryRepository {
    
    private let networkClient: NetworkClientType
    
    public init(networkClient: NetworkClientType) {
        self.networkClient = networkClient
    }
    
    public func findCountry(by countryName: String) async throws -> Domain.CountryEntity {
        do {
            let request = CountryRequest.buildRequest(
                path: "/name/\(countryName)"
            )
            let countryDTOs: [CountryDTO] = try await networkClient.sendRequest(request: request)
            guard let countryDTO = countryDTOs.first else {
                throw CountryError.noCountryFound
            }
            return countryDTO.toEntity()
        } catch {
            guard let error = error as? ApiError else {
                throw CountryError.somethingWentWrong
            }
            throw error.mapper()
        }
    }
    
}
