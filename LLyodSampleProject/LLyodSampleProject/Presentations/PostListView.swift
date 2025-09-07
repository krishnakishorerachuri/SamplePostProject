//
//  PostListView.swift
//  LLyodSampleProject
//
//  Created by R krishna kishore on 07/09/25.
//

import SwiftUI
import Combine

struct PostListView: View {
    @StateObject var viewModel: PostsViewModel
    
    init(container: Container = .shared) {
        _viewModel = StateObject(wrappedValue: container.makeViewModel())
    }
    
    
    var body: some View {
        NavigationStack{
            Group{
                if viewModel.isLoading {
                    ProgressView("Loading posts...")
                }else if let errorMessage = viewModel.errorMessage {
                    Text("Error : \(errorMessage)")
                }else {
                    List(viewModel.posts) { post in
                        NavigationLink(value: post.id) {
                            EquatableView(content: PostView(post: post))
                        }
                    }
                }
            }
            .navigationTitle("Posts")
            .navigationDestination(for: Int.self) { id  in
                PostDetailView(id: id)
            }
            .task {
                viewModel.loadPosts()
            }
        }
        
       
    }
}


