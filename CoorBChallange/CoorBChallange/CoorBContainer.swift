//
//  CoorBContainer.swift
//  CoorBChallange
//
//  Created by Alaa taher on 11/12/2025.
//

import Presentation
import Domain
import Data

@MainActor
struct CoorBContainer: @preconcurrency AppContainer {
    func makeCountryListViewModel() -> CountryListViewModel {
        CountryListViewModel(
            useCase: CountryUseCase(
                repository: CountryRepositoryImplementation(
                    networkClient: URLSessionNetworkClient()
                )
            )
        )
    }
    
    func makeAddCountryViewModel() -> AddCountryViewModel {
        AddCountryViewModel(
            useCase: CountryUseCase(
                repository: CountryRepositoryImplementation(
                    networkClient: URLSessionNetworkClient()
                )
            )
        )
    }
    
    
    
}
