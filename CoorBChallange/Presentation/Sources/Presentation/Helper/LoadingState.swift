//
//  LoadingState.swift
//  Presentation
//
//  Created by Alaa taher on 10/12/2025.
//

public enum LoadingState: Equatable {
    case idle
    case loaded
    case loading
    case failure(String)
    
    public var isLoading: Bool {
        if case .loading = self {
            return true
        }
        
        return false
    }
    
    public var error: String? {
        if case .failure(let error) = self {
            return error
        }
        
        return nil
    }
}
