//
//  BreedsView.swift
//  DogAPI_SwiftUI
//
//  Created by Omkar Ranawade on 2/23/26.
//

import SwiftUI

struct BreedsView: View {

    @StateObject private var viewModel = BreedsViewModel()

    var body: some View {
        NavigationStack {
            ZStack {
                Color.cyan
                    .ignoresSafeArea()

                List(viewModel.breeds) { breed in
                    NavigationLink {
                        BreedImageView(breedModel: breed)
                    } label: {
                        BreedRowView(model: breed)
                    }
                    .listRowBackground(Color.black)
                }
                .scrollContentBackground(.hidden)
                .navigationTitle("Dog Breeds")
            }
        }
        .task {
            await viewModel.loadBreeds()
        }
    }
}

#Preview {
    BreedsView()
}
