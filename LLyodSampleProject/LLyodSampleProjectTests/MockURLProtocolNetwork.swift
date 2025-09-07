//
//  MockURLProtocolNetwork.swift
//  LLyodSampleProjectTests
//
//  Created by R krishna kishore on 07/09/25.
//

import XCTest
import Combine
@testable import LLyodSampleProject

final class MockURLProtocolNetwork: XCTestCase {
    
    var cancellable: Set<AnyCancellable>!
    var client : URLSessionClient!

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
        cancellable = Set<AnyCancellable>()
        let config = URLSessionConfiguration.ephemeral
        config.protocolClasses = [MockURLProtocol.self]
        let session = URLSession(configuration: config)
        client = URLSessionClient(session: session)
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
        cancellable = []
        client = nil
        MockURLProtocol.reset()
    }
    
    
    func testClientWithNetworkSuccess()  {
        let testData = """
            
            [{"id":1, "title":"Title", "body":"Test Body"}]
            """.data(using: .utf8)
        MockURLProtocol.mockData = testData
        MockURLProtocol.mockStatusCode = 200
        
        let endPoint = EndPoint(baseURLString: Constants.baseURL, path:"posts")
        let expectation = XCTestExpectation(description: "Wait for network call to complete")
        
        client.execute(endPoint: endPoint)
            .sink(receiveCompletion: { completion in
                switch completion {
                    case .failure(let Error):
                    XCTFail("Should not fail")
                case .finished:
                    break
                }
                
            }, receiveValue: { data  in
                XCTAssertEqual(data, testData)
                expectation.fulfill()
            })
            .store(in: &cancellable)
        
        wait(for: [expectation], timeout: 5.0)
        
    }
    
    func testClientWithNetworkFailure()  {
        MockURLProtocol.mockError = URLError(.badServerResponse)
        MockURLProtocol.mockStatusCode = 500
        
        let endPoint = EndPoint(baseURLString: Constants.baseURL, path:"posts")
        let expectation = XCTestExpectation(description: "Wait for network call to complete")
        
        client.execute(endPoint: endPoint)
            .sink(receiveCompletion: { completion in
                switch completion {
                    case .failure(let error):
                    XCTAssertTrue(error is URLError)
                    expectation.fulfill()
                    
                case .finished:
                    XCTFail("Should not finish")
             
                   }
                
            }, receiveValue: { _ in
                XCTFail("Should not finish")
            })
            .store(in: &cancellable)
        
        wait(for: [expectation], timeout: 1.0)
        
    }

}
