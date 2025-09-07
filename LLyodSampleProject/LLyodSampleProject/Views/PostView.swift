//
//  PostView.swift
//  LLyodSampleProject
//
//  Created by R krishna kishore on 07/09/25.
//

import SwiftUI

struct PostView: View, Equatable {
    
    static func == (lhs: PostView, rhs: PostView) -> Bool {
        lhs.post == rhs.post
    }
    
    var post : Posts
    
    var body: some View {
        
        VStack(alignment: .leading) {
            Text(post.title)
                .font(.headline)
            Text(post.body)
                .lineLimit(3)
                .font(.caption)
        }
        .padding(.vertical, 10)
        
    }
    
}
