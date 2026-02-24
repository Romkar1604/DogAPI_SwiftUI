//
//  BreedModel.swift
//  DogAPI
//
//  Created by Omkar Ranawade on 2/20/26.
//

import Foundation

struct BreedModel: Identifiable, Hashable {
    let breed: String
    let subBreed: String?
    
    // Stable ID for SwiftUI Lists
    var id: String {
        if let subBreed = subBreed {
            return "\(breed)-\(subBreed)"
        } else {
            return breed
        }
    }
    
    var displayName: String {
        if let sub = subBreed?.capitalized {
            return "\(breed.capitalized) (\(sub))"
        } else {
            return breed.capitalized
        }
    }
}
