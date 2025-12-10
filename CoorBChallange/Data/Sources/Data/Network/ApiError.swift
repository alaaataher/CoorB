//
//  ApiError.swift
//  Data
//
//  Created by Alaa taher on 10/12/2025.
//

public enum ApiError: Error {
    case unableToDecode
    case invalidResponse
    case badRequest
    case other(message: String)
}
