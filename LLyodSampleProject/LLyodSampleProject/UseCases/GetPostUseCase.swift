//
//  GetPostUseCase.swift
//  LLyodSampleProject
//
//  Created by R krishna kishore on 07/09/25.
//

import Foundation
import Combine

public protocol GetPostUseCase {
    func execute() -> AnyPublisher<[Posts], Error>
}

public final class DefaultGetPostUseCase: GetPostUseCase {
    
    private let repository: PostRepository
    
    init(repository: PostRepository) {
        self.repository = repository
    }
    
    public func execute() -> AnyPublisher<[Posts],  Error> {
       return repository.getPosts()
    }
}

public protocol GetPostDetailsUseCase {
    func execute(id : Int) -> AnyPublisher<PostDetails, Error>
}

public final class DefaultGetPostDetailsUseCase: GetPostDetailsUseCase {
    
    private let repository: PostRepository
    
    init(repository: PostRepository) {
        self.repository = repository
    }
    
    public func execute(id: Int) -> AnyPublisher<PostDetails,  Error> {
        return  repository.getPostDetails(id: id)
    }
    
    
}


