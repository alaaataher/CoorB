//
//  AddCountryViewModelTests.swift
//  Presentation
//
//  Created by Alaa taher on 13/12/2025.
//

import XCTest
import Presentation
import Domain

@MainActor
final class AddCountryViewModelTests: XCTestCase {
    
    // Test Case 1:
    func testFetchCountry_WhenCountryNotAlreadyExists() async {
        // Given
        let viewModel = makeSUT()
                
        // When
        let result = await viewModel.fetchCountry(by: "Egypt", countries: [])
        
        // Then
        XCTAssertNotNil(result, "Result should not be nil")
        XCTAssertNotNil(result?.name, "Egypt")
    }
    
    // Test Case 2:
    func testFetchCountry_WhenCountryAlreadyExists() async {
        // Given
        let existingCountry = makeCountryUIModel(name: "Egypt")
        let viewModel = makeSUT()
        
        // When
        let result = await viewModel.fetchCountry(by: "Egypt", countries: [existingCountry])
        
        // Then
        XCTAssertNil(result, "Result should be nil when country is already added")
        
        if case .failure(let message) = viewModel.loadingState {
            XCTAssertEqual(message, "Country already added")
        }
    }

    // Test Case 3:
    func testFetchCountry_WithError() async {
        // Given
        let viewModel = makeSUT(shouldThrowError: true)
        
        // When
        let result = await viewModel.fetchCountry(by: "Egypt", countries: [])
        
        // Then
        XCTAssertNil(result, "Result should be nil when Throw error")
        
        if case .failure(let message) = viewModel.loadingState {
            XCTAssertEqual(message, "Something went wrong")
        }
    }
    
    // MARK: - Helpers
    private func makeSUT(shouldThrowError: Bool = false) -> AddCountryViewModel {
        let mockUseCase = MockCountryUseCase()
        mockUseCase.shouldThrowError = shouldThrowError
        mockUseCase.countryToReturn = makeCountryEntity(name: "Egypt")
        return AddCountryViewModel(useCase: mockUseCase)
    }
    
    // Helper to build a dummy CountryEntity (adjust to your real init)
    private func makeCountryEntity(name: String) -> CountryEntity {
        CountryEntity(
            commonName: name,
            officialName: "Arab Republic of \(name)",
            capital: "Cairo",
            currency: "EGP",
            currencyName: "Egyptian Pound",
            currencySymbol: "£"
        )
    }
    
    // Helper to build a dummy CountryUIModel
    private func makeCountryUIModel(name: String) -> CountryUIModel {
        CountryUIModel(
            id: UUID(),
            name: name,
            capital: "Cairo",
            currency: "EGP"
        )
    }
}
