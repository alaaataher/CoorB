//
//  CountryRequest.swift
//  Data
//
//  Created by Alaa taher on 10/12/2025.
//

import Foundation

struct CountryRequest {
    
    static func buildRequest(path: String,
                             method: HTTPMethod = .get,
                             urlParameters: [String: String] = [:],
                             headers: [String: String] = [:]) -> URLRequest {
        var urlParameters = urlParameters
        return URLRequestBuilder(baseUrl: Config.baseURL,
                                 path: path)
        .set(method: method)
        .set(headers: headers)
        .set(parameters: urlParameters)
        .build()
    }
}
