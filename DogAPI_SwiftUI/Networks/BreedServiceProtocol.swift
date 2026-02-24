//
//  BreedServiceProtocol.swift
//  DogAPI_SwiftUI
//
//  Created by Omkar Ranawade on 2/23/26.
//

import Foundation

protocol BreedServiceProtocol {
    func fetchBreeds() async -> [BreedModel]
    func fetchRandomImage(breed: String, subBreed: String?) async -> String?
}

final class BreedService: BreedServiceProtocol {
    
    func fetchBreeds() async -> [BreedModel] {
        
        let response = await NetworkManager.shared.getDataFromServer(
            url: Constants.API.breedsList,
            type: BreedListResponse.self
        )

        guard let dict = response?.message else { return [] }

        var list: [BreedModel] = []
            
        for (breed, subs) in dict {
            if let subs = subs, !subs.isEmpty {
                subs.forEach {
                    list.append(BreedModel(breed: breed, subBreed: $0))
                }
            } else {
                list.append(BreedModel(breed: breed, subBreed: nil))
            }
        }

        return list.sorted { $0.breed < $1.breed }
    }

    func fetchRandomImage(breed: String, subBreed: String?) async -> String? {
        let url: String = {
            if let sb = subBreed {
                return Constants.API.randomSubBreedImage(breed: breed, sub: sb)
            } else {
                return Constants.API.randomImage(breed: breed)
            }
        }()
        
        let response = await NetworkManager.shared.getDataFromServer(
            url: url,
            type: DogImageResponse.self
        )

        return response?.message
    }
}
