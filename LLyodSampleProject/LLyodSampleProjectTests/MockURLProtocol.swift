//
//  MockURLProtocol.swift
//  LLyodSampleProjectTests
//
//  Created by R krishna kishore on 07/09/25.
//

import Foundation
@testable import LLyodSampleProject

class MockURLProtocol : URLProtocol {
   
    static var mockData: Data?
    static var mockStatusCode : Int = 200
    static var mockError : Error?
    
    override func startLoading() {
        if let error = MockURLProtocol.mockError {
            client?.urlProtocol(self, didFailWithError: error)
            return
        }
        
        let httpResponse = HTTPURLResponse(
            url: request.url!,
            statusCode: MockURLProtocol.mockStatusCode,
            httpVersion: nil,
            headerFields: nil)!
        
        client?.urlProtocol(self, didReceive: httpResponse, cacheStoragePolicy: .allowed)
        
        if let data = MockURLProtocol.mockData {
            client?.urlProtocol(self, didLoad: data)
        }
        
        client?.urlProtocolDidFinishLoading(self)
    }
    
    override class func canInit(with request: URLRequest) -> Bool {
        return true
    }
    
    override class func canonicalRequest(for request: URLRequest) -> URLRequest {
        return request
    }
    
    override func stopLoading() {
        
    }
    
    static func reset() {
        mockData = nil
        mockError = nil
        mockStatusCode = 200
    }
   
}
