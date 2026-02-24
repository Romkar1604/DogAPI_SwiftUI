//
//  BreedListResponse.swift
//  DogAPI_SwiftUI
//
//  Created by Omkar Ranawade on 2/23/26.
//


struct BreedListResponse: Decodable {
    let message: [String: [String]?]?
    let status: String?
}
