//
//  Posts.swift
//  LLyodSampleProject
//
//  Created by R krishna kishore on 07/09/25.
//

import Foundation

public struct Posts : Identifiable, Equatable {
    public var id: Int
    public let title: String
    public let body: String
}

public struct PostDetails : Identifiable, Equatable {
    public var id: Int
    public let userId: Int
    public let title: String
    public let body: String
    public let userName: String?
}
