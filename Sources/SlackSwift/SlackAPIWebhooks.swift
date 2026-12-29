//
//  SlackAPIWebhooks.swift
//  
//
//  Created by Bill Gestrich on 11/26/21.
//

import Foundation
#if canImport(FoundationNetworking)
import FoundationNetworking
#endif



public class SlackAPIWebhooks {
    
    let slackDefaultWebhookURL: URL?
    
    public init(slackDefaultWebhookURL: URL? = nil) {
        self.slackDefaultWebhookURL = slackDefaultWebhookURL
    }
    
    public func post(message: String, webHook: URL? = nil, literal: Bool = false) async throws {
        let request = try makeRequest(message: message, webHook: webHook, literal: literal)
        let session = URLSession.shared
        let (data, response) = try await session.data(withRequest: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw SlackAPIWebhooksError.unexpectedURLResponseType
        }
        
        guard httpResponse.statusCode >= 200 && httpResponse.statusCode < 300 else {
            
            var responseDescription = ""
            if let str = String(data: data, encoding: String.Encoding.utf8) {
                responseDescription = str
            }
            else {
                responseDescription = "Slack webhook response data was not a String. Data byte size is \(data.count)"
            }
            
            throw SlackAPIWebhooksError.invalidStatusCode(code: httpResponse.statusCode, bodyMessage: responseDescription)
        }

    }
    
    func makeRequest(message: String, webHook: URL?, literal: Bool = false) throws -> URLRequest {
        guard let url = webHook ?? slackDefaultWebhookURL else {
            throw SlackAPIWebhooksError.missingWebHookURL
        }

        let payload: [String: Any]
        if literal {
            payload = ["blocks": [[
                "type": "section",
                "text": ["type": "plain_text", "text": message, "emoji": false]
            ]]]
        } else {
            payload = ["text": removeUnsafeSlackStrings(input: message)]
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONSerialization.data(withJSONObject: payload)
        return request
    }

    func removeUnsafeSlackStrings(input: String) -> String {
        var toRet = input
        let unsafeStrings = ["\""]
        for unsafeString in unsafeStrings {
            toRet = toRet.replacingOccurrences(of: unsafeString, with: "")
        }
        
        return toRet
    }
    
    enum SlackAPIWebhooksError: Error {
        case missingWebHookURL
        case unexpectedURLResponseType
        case invalidStatusCode(code: Int, bodyMessage: String)
    }
}
