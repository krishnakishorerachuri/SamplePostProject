//
//  PostDTO.swift
//  LLyodSampleProject
//
//  Created by R krishna kishore on 07/09/25.
//

import Foundation

public struct PostDTO: Codable {
    let id: Int
    let title: String
    let body: String
}

extension PostDTO {
    func toDomain() -> Posts{
        return Posts(id: id, title: title, body: body)
    }
}

public struct PostsDetailDTO: Codable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
}

extension PostsDetailDTO {
    func toDomain(userName : String?) -> PostDetails{
        return PostDetails(id: id, userId: userId, title: title, body: body, userName: userName)
    }
}

public struct UserDTO: Codable {
    let id : Int
    let name : String
}
