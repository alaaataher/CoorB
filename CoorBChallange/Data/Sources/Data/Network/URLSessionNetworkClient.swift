//
//  NetworkClient.swift
//  Data
//
//  Created by Alaa taher on 10/12/2025.
//

import Foundation

public actor URLSessionNetworkClient {
    private let urlSession: URLSession
    public init(urlSession: URLSession = .shared) {
        self.urlSession = urlSession
    }
}

extension URLSessionNetworkClient: NetworkClientType {
    
    public func sendRequest<Model: Sendable>(request: URLRequest) async throws -> Model where Model : Decodable {

        do {
            let (data, urlResponse) = try await urlSession.data(for: request)

            guard let http = urlResponse as? HTTPURLResponse else {
                throw ApiError.invalidResponse
            }
            if (200..<300).contains(http.statusCode) {
                do {
                    return try JSONDecoder().decode(Model.self, from: data)
                } catch {
                    throw ApiError.unableToDecode
                }
            }
            throw ApiError.badRequest
        } catch let apiError as ApiError {
            throw apiError
        } catch {
            throw ApiError.other(message: error.localizedDescription)
        }
    }
    
    
}
