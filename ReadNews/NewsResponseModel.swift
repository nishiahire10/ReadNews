//
//  NewsModel.swift
//  ReadNews
//
//  Created by Nishigandha on 17/05/26.
//

struct NewsResponse: Decodable {
    let articles: [Article]
    let status: String
    let totalResults: Int
}
struct Source: Decodable {
    let id: String?
    let name: String
}

struct Article: Identifiable, Decodable {
    let source: Source
    let author: String?
    let title: String
    let description: String?
    let url: String
    let urlToImage: String?
    let publishedAt: String
    let content: String?

    var id: String { url }
}
