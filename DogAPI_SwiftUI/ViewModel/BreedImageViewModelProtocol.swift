//
//  BreedImageViewModelProtocol.swift
//  DogAPI_SwiftUI
//
//  Created by Omkar Ranawade on 2/23/26.
//


// BreedImageViewModel.swift

import Foundation
internal import Combine

protocol BreedImageViewModelProtocol: AnyObject {
    func loadImage(breed: String, subBreed: String?) async
}

@MainActor
final class BreedImageViewModel: ObservableObject, BreedImageViewModelProtocol {

    private let service: BreedServiceProtocol
    private var cache: [String: String] = [:]

    @Published var imageURL: String?
    @Published var isLoading: Bool = false

    init(service: BreedServiceProtocol = BreedService()) {
        self.service = service
    }

    private func key(breed: String, subBreed: String?) -> String {
        return subBreed == nil ? breed : "\(breed)-\(subBreed!)"
    }

    func loadImage(breed: String, subBreed: String?) async {

        let cacheKey = key(breed: breed, subBreed: subBreed)

        if let cached = cache[cacheKey] {
            self.imageURL = cached
            return
        }

        isLoading = true
        let url = await service.fetchRandomImage(breed: breed, subBreed: subBreed)
        isLoading = false

        if let url = url {
            cache[cacheKey] = url
        }
        self.imageURL = url
    }
}
