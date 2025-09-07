//
//  Network.swift
//  LLyodSampleProject
//
//  Created by R krishna kishore on 07/09/25.
//

import Foundation
import Combine

protocol APIClient {
    func execute(endPoint : EndPoint) -> AnyPublisher<Data, Error>
}

public class URLSessionClient : APIClient {
    
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func execute(endPoint: EndPoint) -> AnyPublisher<Data, any Error> {
        
        guard  let url  = URL(string: endPoint.urlString) else {
            return Fail(error: URLError(.badURL)).eraseToAnyPublisher()
        }
        
        return session.dataTaskPublisher(for: url)
            .tryMap { output in
                guard let http = output.response as? HTTPURLResponse, 200..<300 ~= http.statusCode else {
                    throw URLError(.badServerResponse)
                }
                
                return output.data
            }
            .eraseToAnyPublisher()
        
    }
}
