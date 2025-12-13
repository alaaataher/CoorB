//
//  AddCountryViewModel.swift
//  Presentation
//
//  Created by Alaa taher on 11/12/2025.
//

import Foundation
import Domain

@MainActor
@Observable
public final class AddCountryViewModel {
    public var loadingState: LoadingState = .idle
    
    private let useCase: CountryUseCaseType
    
    public init(useCase: CountryUseCaseType) {
        self.useCase = useCase
    }
    
    public func fetchCountry(by country: String,
                      countries: [CountryUIModel]) async -> CountryUIModel? {
        if countries.contains(where: {$0.name.lowercased() == country.lowercased()}) {
            loadingState = .failure("Country already added")
        } else {
            do {
                loadingState = .loading
                let countryEntity = try await useCase.findCountry(by: country)
                loadingState = .loaded
                return countryEntity.toUIModel()
            } catch {
                loadingState = .failure(error.localizedDescription)
            }
        }
        return nil
    }
}
