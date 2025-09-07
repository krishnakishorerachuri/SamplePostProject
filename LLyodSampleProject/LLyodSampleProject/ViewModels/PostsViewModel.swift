//
//  PostsViewModel.swift
//  LLyodSampleProject
//
//  Created by R krishna kishore on 07/09/25.
//

import Foundation
import Combine

class PostsViewModel : ObservableObject {
    @Published var posts :[Posts] = []
    @Published var isLoading : Bool = false
    @Published var errorMessage : String?
    
    var postsUseCase : GetPostUseCase
    var cancellabels : Set<AnyCancellable> = []
    
    init( postsUseCase: GetPostUseCase ) {
        self.postsUseCase = postsUseCase
    }
    
    func loadPosts() {
        isLoading = true
        errorMessage = nil
        
        postsUseCase.execute()
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { [weak self]completion in
                self?.isLoading = false
                switch completion{
                case .finished:
                    break
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
                
            }, receiveValue: { [weak self] posts in
                self?.posts = posts
                
            })
            .store(in: &cancellabels)
    }
}
