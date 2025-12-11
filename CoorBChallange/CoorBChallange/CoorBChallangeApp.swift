//
//  CoorBChallangeApp.swift
//  CoorBChallange
//
//  Created by Alaa taher on 10/12/2025.
//

import SwiftUI
import Presentation

@main
struct CoorBChallangeApp: App {
    private let container = CoorBContainer()

    var body: some Scene {
        WindowGroup {
            CountryListView(container: container, viewModel: container.makeCountryListViewModel())
        }
    }
}
