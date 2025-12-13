//
//  CountryUIModel.swift
//  Presentation
//
//  Created by Alaa taher on 10/12/2025.
//

import Foundation

public struct CountryUIModel: Identifiable, Hashable {
    public let id: UUID
    public let name: String
    public let capital: String
    public let currency: String
    
    public init(id: UUID, name: String, capital: String, currency: String) {
        self.id = id
        self.name = name
        self.capital = capital
        self.currency = currency
    }
}
