//
//  NewsViewModel.swift
//  ReadNews
//
//  Created by Nishigandha on 17/05/26.
//
import Foundation
import Combine

class NewsViewModel: ObservableObject {
    @Published var news: [Article] = []
    @Published var isLoading: Bool = false
    @Published var hasError: Bool = false
    
    private var cancellables: Set<AnyCancellable> = []
    
    func fetchArticles() {
        isLoading = true
        hasError = false
        guard let url = URL(string: "https://newsapi.org/v2/top-headlines?country=us&apiKey=e6f3a1d864b6488194cc2dc12bddfb28") else {
            isLoading = false
            hasError = true
            return
        }
                
        URLSession.shared.dataTaskPublisher(for: url)
            .map { $0.data }
            .decode(type: NewsResponse.self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { completion in
                self.isLoading = false
                switch completion {
                case .failure(let error):
                    self.hasError = true
                    print(error)
                default:
                    break
                }
                
            }, receiveValue: { articles in
                self.news = articles.articles
                
            })
            .store(in: &cancellables)
    }
}


