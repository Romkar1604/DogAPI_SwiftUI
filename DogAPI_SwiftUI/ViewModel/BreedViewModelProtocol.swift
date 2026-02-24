//
//  BreedViewModelProtocol.swift
//  DogAPI_SwiftUI
//
//  Created by Omkar Ranawade on 2/23/26.
//


// BreedsViewModel.swift

import Foundation
internal import Combine

protocol BreedViewModelProtocol: AnyObject {
    func loadBreeds() async
    func breed(at index: Int) -> BreedModel
    func count() -> Int
}

@MainActor
final class BreedsViewModel: ObservableObject, BreedViewModelProtocol {

    private let service: BreedServiceProtocol
    @Published var breeds: [BreedModel] = []

    init(service: BreedServiceProtocol = BreedService()) {
        self.service = service
    }

    func loadBreeds() async {
        let fetched = await service.fetchBreeds()
        self.breeds = fetched
    }

    func breed(at index: Int) -> BreedModel {
        return breeds[index]
    }

    func count() -> Int {
        return breeds.count
    }
}
