//
//  NetworkClientType.swift
//  Data
//
//  Created by Alaa taher on 10/12/2025.
//

import Foundation

public protocol NetworkClientType: Sendable {
    func sendRequest<Model: Decodable>(request: URLRequest) async throws -> Model
}
