
//
//  Untitled.swift
//  LLyodSampleProject
//
//  Created by R krishna kishore on 07/09/25.
//

import Foundation

public enum APIError: Error {
    
    case invalidResponse
    case decodingError(String)
    case urlError(String)
    case httpError(Int)
    
    public var errorDescription: String? {
        switch self {
        case .invalidResponse:
            return "Invalid Response"
        case .decodingError(let message):
            return message
        case .urlError(let message):
            return message
        case .httpError(let code):
            return "HTTP Error: \(code)"
        }
    }
}
