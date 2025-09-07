//
//  PostDetailsViewModel.swift
//  LLyodSampleProject
//
//  Created by R krishna kishore on 07/09/25.
//

import Foundation
import Combine

class PostDetailsViewModel  : ObservableObject {
    
    @Published var post: PostDetails?
    @Published var isLoading: Bool = false
    @Published var error : String?
    
    private var cancellables: Set<AnyCancellable> = []
    
    public var id: Int
    
    var getDetailUsecase: GetPostDetailsUseCase
    
    init(id : Int, getDetailUsecase: GetPostDetailsUseCase) {
        self.id = id
        self.getDetailUsecase = getDetailUsecase
    }
    
    func loadPosdDetails(id: Int) {
        isLoading = true
        error = nil
        
        getDetailUsecase.execute(id: id)
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { [weak self] completion in
                guard let self = self else { return }
                self.isLoading = false
                switch completion {
                case .failure(let error):
                    self.error = error.localizedDescription
                case .finished:
                    break
                }
            }, receiveValue: { [weak self ] postDetails in
                guard let self = self else { return }
                self.post = postDetails
                
            })
            .store(in: &cancellables)
       
    }
    
    
    
    
}
