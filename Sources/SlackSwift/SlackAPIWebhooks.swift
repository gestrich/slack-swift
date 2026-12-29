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
    
    public func post(message: String, webHook: URL? = nil) async throws {
        try await send(makeRequest(message: message, webHook: webHook))
    }

    public func post(blocks: [any SlackBlock], fallback: String? = nil, webHook: URL? = nil) async throws {
        try await send(makeRequest(blocks: blocks, fallback: fallback, webHook: webHook))
    }

    private func send(_ request: URLRequest) async throws {
        let (data, response) = try await URLSession.shared.data(withRequest: request)
        guard let http = response as? HTTPURLResponse else {
            throw SlackAPIWebhooksError.unexpectedURLResponseType
        }
        guard (200..<300).contains(http.statusCode) else {
            throw SlackAPIWebhooksError.invalidStatusCode(
                code: http.statusCode, bodyMessage: String(decoding: data, as: UTF8.self)
            )
        }
    }

    func makeRequest(message: String, webHook: URL?) throws -> URLRequest {
        try request(Payload(text: removeUnsafeSlackStrings(input: message), blocks: nil), webHook: webHook)
    }

    func makeRequest(blocks: [any SlackBlock], fallback: String?, webHook: URL?) throws -> URLRequest {
        guard (1...50).contains(blocks.count) else {
            throw SlackAPIWebhooksError.invalidBlockCount(blocks.count)
        }
        return try request(Payload(text: fallback, blocks: SlackBlockList(blocks)), webHook: webHook)
    }

    private struct Payload: Encodable {
        let text: String?
        let blocks: SlackBlockList?
    }

    private func request(_ payload: Payload, webHook: URL?) throws -> URLRequest {
        guard let url = webHook ?? slackDefaultWebhookURL else {
            throw SlackAPIWebhooksError.missingWebHookURL
        }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(payload)
        return request
    }

    func removeUnsafeSlackStrings(input: String) -> String {
        input.replacingOccurrences(of: "\"", with: "")
    }

    public enum SlackAPIWebhooksError: Error {
        case invalidBlockCount(Int)
        case missingWebHookURL
        case unexpectedURLResponseType
        case invalidStatusCode(code: Int, bodyMessage: String)
    }
}

public extension SlackAPIWebhooks {
    func post(
        fallback: String? = nil, webHook: URL? = nil,
        @SlackBlockBuilder blocks: () -> [any SlackBlock]
    ) async throws {
        try await post(blocks: blocks(), fallback: fallback, webHook: webHook)
    }
}
