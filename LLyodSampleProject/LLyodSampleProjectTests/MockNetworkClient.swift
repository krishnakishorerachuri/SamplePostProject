//
//  MockNetworkClient.swift
//  LLyodSampleProjectTests
//
//  Created by R krishna kishore on 07/09/25.
//

import Foundation
import XCTest
import Combine
@testable import LLyodSampleProject

class MockNetworkClientTests: XCTestCase {
    
}

class MockAPIClient : APIClient {
    
    var shouldFail: Bool = false
    var mockData: Data?
    var mockError: Error?
    
    func execute(endPoint: EndPoint) -> AnyPublisher<Data, Error> {
        if shouldFail{
            return Fail(error: mockError ?? URLError(.badServerResponse))
                .eraseToAnyPublisher()
                
        }
        
        return Just(mockData ?? Data())
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
        
        
    }
    
    
}
