//
//  ReadNewsTests.swift
//  ReadNewsTests
//
//  Created by Nishigandha on 17/05/26.
//

import Foundation
import Testing
@testable import ReadNews

@MainActor
struct ReadNewsTests {
    @Test func newsResponseDecodesArticlesWithNullableFields() throws {
        let json = """
        {
            "status": "ok",
            "totalResults": 1,
            "articles": [
                {
                    "source": {
                        "id": null,
                        "name": "CBS News"
                    },
                    "author": null,
                    "title": "A hospital worker felt healthy",
                    "description": null,
                    "url": "https://example.com/article",
                    "urlToImage": null,
                    "publishedAt": "2026-05-17T12:00:00Z",
                    "content": null
                }
            ]
        }
        """

        let data = try #require(json.data(using: .utf8))
        let response = try JSONDecoder().decode(NewsResponse.self, from: data)
        let article = try #require(response.articles.first)

        #expect(response.status == "ok")
        #expect(response.totalResults == 1)
        #expect(article.source.name == "CBS News")
        #expect(article.author == nil)
        #expect(article.description == nil)
        #expect(article.urlToImage == nil)
        #expect(article.content == nil)
    }

    @Test func articleIdentifierUsesArticleURL() throws {
        let article = Article(
            source: Source(id: "source-id", name: "Example Source"),
            author: "Reporter",
            title: "Example Title",
            description: "Example description",
            url: "https://example.com/news/example-title",
            urlToImage: "https://example.com/image.jpg",
            publishedAt: "2026-05-17T12:00:00Z",
            content: "Example content"
        )

        #expect(article.id == "https://example.com/news/example-title")
    }
}
