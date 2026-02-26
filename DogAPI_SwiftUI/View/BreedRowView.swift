//
//  BreedRowView.swift
//  DogAPI_SwiftUI
//
//  Created by Omkar Ranawade on 2/23/26.
//

import SwiftUI

struct BreedRowView: View {

    let model: BreedModel

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(model.breed.capitalized)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(.white)

            if let sub = model.subBreed, !sub.isEmpty {
                Text(sub.capitalized)
                    .font(.system(size: 14))
                    .foregroundStyle(.white.opacity(0.8))
                    .lineLimit(2)
            }
        }
        .padding(.vertical, 8)
    }
}
