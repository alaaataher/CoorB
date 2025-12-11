//
//  AddCountryView.swift
//  Presentation
//
//  Created by Alaa taher on 11/12/2025.
//

import SwiftUI

public struct AddCountryView: View {
    @Binding var countryList: [CountryUIModel]
    @Environment(\.dismiss) private var dismiss
    @State private var country = ""
    private let viewModel: AddCountryViewModel
    
    init(countryList: Binding<[CountryUIModel]>, viewModel: AddCountryViewModel) {
        self._countryList = countryList
        self.viewModel = viewModel
    }

    public var body: some View {
        VStack {
            TextField("Search country", text: $country)
                .padding(12)
                .background(.black.opacity(0.12), in: RoundedRectangle(cornerRadius: 10))
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(.white.opacity(0.7), lineWidth: 1)
                )
                .padding()
            
            if case .failure(let message) = viewModel.loadingState {
                Text(message)
                    .foregroundColor(.red)
                    .font(.caption)
            }
            
            Button("Find Country") {
                Task {
                    if let selectedCountry = await viewModel.fetchCountry(by: country, countries: countryList) {
                        countryList.append(selectedCountry)
                        dismiss()
                    }
                }
                
            }
            .buttonStyle(.borderedProminent)
            .disabled(country.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            
            if case .loading = viewModel.loadingState {
                ProgressView("Loading...")
                    .padding(.top, 8)
            }
        }
        .padding()
        .frame(maxHeight: .infinity)
        
    }
}
