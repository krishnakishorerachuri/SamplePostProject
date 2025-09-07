//
//  PostRepository.swift
//  LLyodSampleProject
//
//  Created by R krishna kishore on 07/09/25.
//

import Foundation
import Combine

public protocol PostsRemoteDataSource {
    func fetchPosts() -> AnyPublisher<[PostDTO], Error>
    func fechPost(id: Int) -> AnyPublisher<PostsDetailDTO, Error>
    func fetchUser(id: Int) -> AnyPublisher<UserDTO, Error>
    
}

final class PostsRemoteDataSourceImp : PostsRemoteDataSource {
    
    private let apiClient : APIClient
    private let decoder : JSONDecoder
    
    init(apiClient : APIClient, decoder : JSONDecoder = JSONDecoder()) {
        self.apiClient = apiClient
        self.decoder = decoder
    }
    
    func fetchPosts() -> AnyPublisher<[PostDTO], Error> {
        apiClient.execute(endPoint: EndPoint(baseURLString: Constants.baseURL, path: "posts"))
            .decode(type: [PostDTO].self, decoder: JSONDecoder())
            .mapError { error in
                if let de = error as? DecodingError {
                    return APIError.decodingError("\(de.localizedDescription)")
                }
                return error
                
            }
            .eraseToAnyPublisher()
    }
    
    func fechPost(id: Int) -> AnyPublisher<PostsDetailDTO, Error> {
        apiClient.execute(endPoint: EndPoint(baseURLString: Constants.baseURL,  path: "posts/\(id)"))
            .decode(type: PostsDetailDTO.self, decoder: JSONDecoder())
            .mapError{ error in
                if let de = error as? DecodingError {
                    return APIError.decodingError("\(de.localizedDescription)")
                }
                return error
            }
            .eraseToAnyPublisher()
    }
    
    func fetchUser(id: Int) -> AnyPublisher<UserDTO, Error> {
        apiClient.execute(endPoint: EndPoint(baseURLString: Constants.baseURL,  path: "users/\(id)"))
            .decode(type: UserDTO.self, decoder: JSONDecoder())
            .mapError{ error in
                if let de = error as? DecodingError {
                    return APIError.decodingError("\(de.localizedDescription)")
                }
                return error
            }
            .eraseToAnyPublisher()
    }
    
    
    
    
}
