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
}
