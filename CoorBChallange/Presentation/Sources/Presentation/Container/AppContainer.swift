//
//  AppContainer.swift
//  Presentation
//
//  Created by Alaa taher on 11/12/2025.
//

public protocol AppContainer {
    func makeCountryListViewModel() -> CountryListViewModel
    func makeAddCountryViewModel() -> AddCountryViewModel
}
