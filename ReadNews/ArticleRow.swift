//
//  ArticleRow.swift
//  ReadNews
//
//  Created by Nishigandha on 17/05/26.
//
import SwiftUI
 
struct ArticleRow: View {
    let article: Article

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            ArticleImage(urlString: article.urlToImage, contentMode: .fill)
                .frame(width: 96, height: 72)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 6) {
                Text(article.title)
                    .font(.headline)
                    .lineLimit(2)

                Text(article.source.name)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

