//
//  CountryDetailsView.swift
//  Presentation
//
//  Created by Alaa taher on 11/12/2025.
//

import SwiftUI

public struct CountryDetailView: View {
    let country: CountryUIModel
    
    public init(country: CountryUIModel) {
        self.country = country
    }
    
    public var body: some View {
        Form {
            Section(header: Text("Country")) {
                HStack {
                    Text("Name")
                    Spacer()
                    Text(country.name)
                        .foregroundColor(.secondary)
                }
            }
            
            Section(header: Text("Details")) {
                HStack {
                    Text("Capital")
                    Spacer()
                    Text(country.capital)
                        .foregroundColor(.secondary)
                }
                
                HStack {
                    Text("Currency")
                    Spacer()
                    Text(country.currency)
                        .foregroundColor(.secondary)
                }
            }
        }
        .navigationTitle(country.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
