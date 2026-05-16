//
//  BooksAPIClient.swift
//  booklist
//
//  Created by たくらてるよし on 2026/05/16.
//

import SwiftUI

class BooksAPIClient: ObservableObject {
    @Published var books: BookResponse?
    private let apiClient = APIClient()
    
    func fetchBooks(queryString: String){
        Task { @MainActor in
            self.books = await apiClient.fetchData(
                from: "https://www.googleapis.com/books/v1/volumes?q=\(queryString)&key=AIzaSyCcDZcW_D7-Da9TmvYQI1qgfNqceQWGUNY",
                responseType: BookResponse.self)
        }
    }
}
