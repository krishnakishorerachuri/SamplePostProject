//
//  DataSourceTests.swift
//  LLyodSampleProject
//
//  Created by R krishna kishore on 07/09/25.
//

import XCTest
@testable import LLyodSampleProject
import Combine

final class DataSourceTests: XCTestCase {
    
    var mockNetworkClient : MockAPIClient!
    var postRemoteDataSource : PostsRemoteDataSourceImp!
    var cancellable : Set<AnyCancellable>!
    
    override  func setUp() {
        cancellable = Set<AnyCancellable>()
        mockNetworkClient =  MockAPIClient()
        postRemoteDataSource = PostsRemoteDataSourceImp(apiClient: mockNetworkClient)
    }
    
    override  func tearDown() {
        cancellable = nil
        mockNetworkClient = nil
        postRemoteDataSource = nil
    }
    
    func testGetPostsSuccess() {
        let mockPosts = [PostDTO(id: 1, title: "Title", body: "Test Body")]
        let mockData  = try! JSONEncoder().encode(mockPosts)
        
        mockNetworkClient.mockData = mockData
        
        let exp = XCTestExpectation(description: "Wait for network")
        
        postRemoteDataSource.fetchPosts()
            .sink(receiveCompletion: { completion in
                switch completion {
                case .finished:
                    exp.fulfill()
                case .failure(let error):
                    XCTFail("Unexpected error: \(error)")
                }
                
            }, receiveValue: { posts in
                XCTAssertEqual(posts.count, 1)
            })
            .store(in: &cancellable)
        
        wait(for: [exp], timeout: 1.0)
        
    }
    
    func testFetchPostsDecodingError() {
        mockNetworkClient.mockData = "ivalid json".data(using: .utf8)
        
        let exp = XCTestExpectation(description: "Wait for network")
        
        postRemoteDataSource.fetchPosts()
            .sink(receiveCompletion: { completion in
                switch completion {
                case .finished:
                    XCTFail("Expected error")
                case .failure(let error ):
                    XCTAssertTrue(error is APIError)
                    exp.fulfill()
                }
                
            }, receiveValue: { _ in
                XCTFail("Should not come")
                
            })
            .store(in: &cancellable)
        
        wait(for: [exp], timeout: 1.0)
    }
    
}
