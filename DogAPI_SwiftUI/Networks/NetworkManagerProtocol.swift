//
//  NetworkManagerProtocol.swift
//  DogAPI_SwiftUI
//
//  Created by Omkar Ranawade on 2/23/26.
//


import Foundation

protocol NetworkManagerProtocol {
    func getDataFromServer<T: Decodable>(url: String, type: T.Type) async -> T?
}

final class NetworkManager: NetworkManagerProtocol {

    static let shared = NetworkManager()
    private init() {}

    func getDataFromServer<T: Decodable>(url: String, type: T.Type) async -> T? {

        guard let serverURL = URL(string: url) else {
            print("Invalid URL")
            return nil
        }

        do {
            let (data, response) = try await URLSession.shared.data(from: serverURL)

            if let http = response as? HTTPURLResponse,
               http.statusCode != 200 {
                return nil
            }

            let decoded = try JSONDecoder().decode(T.self, from: data)
            return decoded

        } catch {
            print("Network error:", error)
            return nil
        }
    }
}
