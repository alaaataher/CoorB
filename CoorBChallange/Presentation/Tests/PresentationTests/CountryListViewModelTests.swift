//
//  CountryListViewModelTests.swift
//  Presentation
//
//  Created by Alaa taher on 13/12/2025.
//

import XCTest
import Presentation
import Domain

@MainActor
final class CountryListViewModelTests: XCTestCase {
    
    // Test Case 1:
    func testFetchCountry() {
        // Given
        let viewModel = makeSUT()
        let expectation = expectation(description: "fetchCountry finished")

        // When
        viewModel.fetchCountry(by: "Egypt")
        // Start observing `countries`
        withObservationTracking {
            _ = viewModel.countries   // mark as dependency
        } onChange: {
            // This is called when `countries` changes
            expectation.fulfill()
        }
        
        // Then
        wait(for: [expectation], timeout: 1.0)
        XCTAssertEqual(viewModel.countries.count, 1, "Result should not be nil")
        XCTAssertNotNil(viewModel.countries.first?.name, "Egypt")
    }
    
    // Test Case 2:
    func testAddCountry() {
        // Given
        let viewModel = makeSUT()
        
        // When
        viewModel.addCountry(with: makeCountryUIModel(name: "Egypt"))
        
        // Then
        XCTAssertEqual(viewModel.countries.count, 1, "Result should not be nil")
        XCTAssertNotNil(viewModel.countries.first?.name, "Egypt")
    }
    
    // Test Case 3:
    func testDeleteCountry() {
        // Given
        let viewModel = makeSUT()
        viewModel.countries = [makeCountryUIModel(name: "Egypt"), makeCountryUIModel(name: "France")]
        // When
        viewModel.deleteCountry(at: IndexSet(integer: 1))
        
        // Then
        XCTAssertEqual(viewModel.countries.count, 1, "Result should not be nil")
        XCTAssertNotNil(viewModel.countries.first?.name, "Egypt")
    }
    
    // Test Case 4:
    func testFetchCountry_WithError() {
        // Given
        let viewModel = makeSUT(shouldThrowError: true)
        let expectation = expectation(description: "fetchCountry Error")

        // When
        viewModel.fetchCountry(by: "Egypt")
        // Fulfill after a tiny delay to let Task execute
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            expectation.fulfill()
        }
        
        // Then
        wait(for: [expectation], timeout: 1.0)
        if case .failure(let message) = viewModel.loadingState {
            XCTAssertEqual(message, "Something went wrong")
        }
    }
    
    // MARK: - Helpers
    private func makeSUT(shouldThrowError: Bool = false) -> CountryListViewModel {
        let mockUseCase = MockCountryUseCase()
        mockUseCase.shouldThrowError = shouldThrowError
        mockUseCase.countryToReturn = makeCountryEntity(name: "Egypt")
        return CountryListViewModel(useCase: mockUseCase)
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
