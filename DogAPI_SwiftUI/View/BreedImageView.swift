//
//  BreedImageView.swift
//  DogAPI_SwiftUI
//
//  Created by Omkar Ranawade on 2/23/26.
//


// BreedImageView.swift

import SwiftUI

struct BreedImageView: View {

    let breedModel: BreedModel
    @StateObject private var viewModel = BreedImageViewModel()

    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            VStack {
                if viewModel.isLoading && viewModel.imageURL == nil {
                    ProgressView()
                        .tint(.white)
                } else if let urlString = viewModel.imageURL,
                          let url = URL(string: urlString) {

                    AsyncImage(url: url) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                                .tint(.white)
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFit()
                                .frame(maxWidth: .infinity)
                                .frame(height: 320)
                        case .failure:
                            Image(systemName: "photo")
                                .resizable()
                                .scaledToFit()
                                .frame(height: 120)
                                .foregroundColor(.gray)
                        @unknown default:
                            EmptyView()
                        }
                    }

                } else {
                    Image(systemName: "photo")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 120)
                        .foregroundColor(.gray)
                }
            }
            .padding()
        }
        .navigationTitle(breedModel.displayName)
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.loadImage(breed: breedModel.breed,
                                      subBreed: breedModel.subBreed)
        }
    }
}

struct BreedImageView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            BreedImageView(
                breedModel: BreedModel(breed: "pug", subBreed: nil)
            )
        }
    }
}