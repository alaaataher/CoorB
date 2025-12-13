//
//  CountryListViewModel.swift
//  Presentation
//
//  Created by Alaa taher on 10/12/2025.
//
import Foundation
import Domain

@MainActor
@Observable
public final class CountryListViewModel {
    public var countries: [CountryUIModel] = []
    public var loadingState: LoadingState = .idle
    
    private let useCase: CountryUseCaseType
    
    public init(useCase: CountryUseCaseType) {
        self.useCase = useCase
    }
    
    public func addCountry(with model: CountryUIModel) {
        self.countries.append(model)
    }
    
    public func deleteCountry(at index: IndexSet) {
        if countries.count == 1 {
            loadingState = .failure("You must have at least one country in the list.")
        } else {
            guard let index = index.first else { return }
            self.countries.remove(at: index)
        }
    }
    
    public func canAddMoreCountries() -> Bool {
        if countries.count >= 5 {
            loadingState = .failure("You can add up to 5 countries only.")
            return false
        }
        return true
    }
    
    public func fetchCountry(by country: String) {
        Task {
            do {
                loadingState = .loading
                let countryEntity = try await useCase.findCountry(by: country)
                let countryUIModel = countryEntity.toUIModel()
                countries.append(countryUIModel)
                loadingState = .loaded
            } catch {
                loadingState = .failure(error.localizedDescription)
            }
        }
    }
}
