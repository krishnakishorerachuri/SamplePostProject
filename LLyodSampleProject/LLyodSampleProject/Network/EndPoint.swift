//
//  EndPoint.swift
//  LLyodSampleProject
//
//  Created by R krishna kishore on 07/09/25.
//

import Foundation

public enum HTTPMethod : String {
    case GET = "GET"
    case POST = "POST"
}

public struct EndPoint {
    let baseURLString : String
    let path : String
    var httpMethod : HTTPMethod = .GET
    var body : Data? = nil
    var urlString : String {
        return "\(baseURLString)\(path)"
    }
    
    public init(baseURLString: String, path: String, body: Data? = nil) {
        self.baseURLString = baseURLString
        self.path = path
        self.body = body
    }
  
}
