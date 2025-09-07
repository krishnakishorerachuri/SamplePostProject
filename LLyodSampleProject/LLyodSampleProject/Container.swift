//
//  Container.swift
//  LLyodSampleProject
//
//  Created by R krishna kishore on 07/09/25.
//

import Foundation

public final class Container {
    
    public static let shared = Container()
    
    private init() {}
    
    func makeApIClient() -> APIClient { return URLSessionClient() }
    
    func makeRemoteDataSource() -> PostsRemoteDataSource {
        return PostsRemoteDataSourceImp(apiClient: makeApIClient())
    }
    
    func makeRepository() -> PostRepository {
        return PostRepositoryImp( remoteDataSource: makeRemoteDataSource())
    }
    
    func getPostsUseCase() -> GetPostUseCase {
        return DefaultGetPostUseCase(repository: makeRepository())
    }
    
    func getPpostDetailsUseCase() -> GetPostDetailsUseCase {
        return DefaultGetPostDetailsUseCase(repository: makeRepository())
    }
    
    func makeViewModel() -> PostsViewModel {
        return PostsViewModel(postsUseCase: getPostsUseCase())
    }
    
    func makePostListsDetailViewModel(postId: Int) -> PostDetailsViewModel {
        return PostDetailsViewModel(id: postId, getDetailUsecase: getPpostDetailsUseCase())
    }
    
    
    
    
    
}
