//
//  NewsDetailView.swift
//  ReadNews
//
//  Created by Nishigandha on 17/05/26.
//
import SwiftUI

struct ArticleView: View {
    let article: Article

    private var cleanedContent: String? {
        article.content?.replacing(/\s*\[\+\d+ chars\]$/, with: "")
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                ArticleImage(urlString: article.urlToImage, contentMode: .fit)
                    .frame(maxWidth: .infinity)
                    .frame(height: 220)
                    .clipShape(RoundedRectangle(cornerRadius: 8))

                Text(article.title)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity, alignment: .leading)

                Text(article.source.name)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, alignment: .leading)

                if let description = article.description {
                    Text(description)
                        .font(.body)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                if let cleanedContent {
                    Text(cleanedContent)
                        .font(.body)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                if let url = URL(string: article.url) {
                    Link("Read Full Article", destination: url)
                        .font(.headline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .padding(.vertical, 12)
        }
        .padding(.horizontal, 16)
    }
}
