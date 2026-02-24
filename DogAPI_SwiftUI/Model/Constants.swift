//
//  Constants.swift
//  DogAPI_SwiftUI
//
//  Created by Omkar Ranawade on 2/23/26.
//


struct Constants {
    
    struct API {
        static let baseURL = "https://dog.ceo/api"
        static let breedsList = "\(baseURL)/breeds/list/all"
        
        // dynamic endpoints
        static func randomImage(breed: String) -> String {
            return "\(baseURL)/breed/\(breed)/images/random"
        }

        static func randomSubBreedImage(breed: String, sub: String) -> String {
            return "\(baseURL)/breed/\(breed)/\(sub)/images/random"
        }
    }
}
