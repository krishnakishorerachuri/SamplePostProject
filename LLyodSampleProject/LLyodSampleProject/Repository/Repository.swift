//
//  Repository.swift
//  LLyodSampleProject
//
//  Created by R krishna kishore on 07/09/25.
//

import Foundation
import Combine

public protocol PostRepository {
    func getPosts() -> AnyPublisher<[Posts], Error>
    func getPostDetails(id: Int) -> AnyPublisher<PostDetails, Error>
}

public final class PostRepositoryImp  : PostRepository {
  
    
    private let remoteDataSource : PostsRemoteDataSource
    
    init(remoteDataSource: PostsRemoteDataSource) {
        self.remoteDataSource = remoteDataSource
    }
    
    public func getPosts() -> AnyPublisher<[Posts], Error> {
        remoteDataSource.fetchPosts()
            .map{$0.map{$0.toDomain()}}
            .eraseToAnyPublisher()
    }
    
    public func getPostDetails(id: Int) -> AnyPublisher<PostDetails, Error> {
        let detail = remoteDataSource.fechPost(id: id)
        return detail
            .flatMap { detailDTO -> AnyPublisher<PostDetails, Error> in
                self.remoteDataSource.fetchUser(id: detailDTO.id)
                    .map{user in detailDTO.toDomain(userName: user.name)}
                    .eraseToAnyPublisher()
            }
            .eraseToAnyPublisher()
    }
}
