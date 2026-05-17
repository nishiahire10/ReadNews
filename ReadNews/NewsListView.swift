//
//  ContentView.swift
//  ReadNews
//
//  Created by Nishigandha on 17/05/26.
//

import SwiftUI

struct NewsListView: View {
    @StateObject private var viewModel = NewsViewModel()
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView("Fetching Headlines")
                } else {
                    List {
                        if viewModel.hasError {
                            ContentUnavailableView("Unable to Load News", systemImage: "exclamationmark.triangle", description: Text("Pull down to try again."))
                        } else if viewModel.news.isEmpty {
                            ContentUnavailableView("No Articles", systemImage: "newspaper", description: Text("Pull down to refresh."))
                        } else {
                            ForEach(viewModel.news) { article in
                                NavigationLink(destination: ArticleView(article: article)) {
                                    ArticleRow(article: article)
                                }
                            }
                        }
                    }
                    .listStyle(.plain)
                    .refreshable {
//                        viewModel.fetchArticles()
                    }
                }
            }
            .navigationTitle("Latest News")
            .navigationBarTitleDisplayMode(.inline)
        }
        .task {
            viewModel.fetchArticles()
        }
    }
}





#Preview {
    NewsListView()
}
