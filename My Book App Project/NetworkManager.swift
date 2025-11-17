//
//  NetworkManager.swift
//  My Book App Project
//
//  Created by Asad Nisar on 12/11/25.
//

import Foundation
import Combine

@MainActor
final class NetworkManager: ObservableObject {
    @Published private(set) var books: [Book] = []

    func fetchBooks(subject: String) {
        Task {
            await loadBooks(subject: subject)
        }
    }

    private func loadBooks(subject: String) async {
        let urlString = "https://openlibrary.org/subjects/\(subject).json?limit=20"
        guard let url = URL(string: urlString) else { return }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decoded = try JSONDecoder().decode(BookResponse.self, from: data)
            books = decoded.works
        } catch {
            print("Network error:", error)
        }
    }
}
