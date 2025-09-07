//
//  PostDetailView.swift
//  LLyodSampleProject
//
//  Created by R krishna kishore on 07/09/25.
//
import SwiftUI

struct PostDetailView: View {
    @StateObject var viewModel: PostDetailsViewModel
    
    init(id : Int) {
        _viewModel = StateObject(wrappedValue: PostDetailsViewModel(id: id, getDetailUsecase: Container.shared.getPpostDetailsUseCase()) )
    }
  
    var body: some View {
       Group {
           if viewModel.isLoading {
               ProgressView("Loading Detail...")
           }else if let  error = viewModel.error {
               Text("Error \(error)")
           }else if let post = viewModel.post {
               ScrollView{
                   VStack(alignment: .leading, spacing: 10) {
                       Text(post.title)
                           .font(.headline)
                       Text(post.body)
                           .font(.body)
                   }
               }
               .padding()
           }
        }
       .navigationTitle("Post detail")
       .task {
           viewModel.loadPosdDetails(id: viewModel.id)
       }
    }
}


