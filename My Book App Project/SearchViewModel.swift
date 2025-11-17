import Foundation
import Combine

@MainActor
final class SearchViewModel: ObservableObject {
    enum State {
        case idle
        case loading
        case results([SearchResult])
        case empty
        case error(String)
    }

    @Published var query: String = ""
    @Published private(set) var state: State = .idle
    @Published private(set) var trendingTopics: [String] = [
        "Dystopian",
        "Self Help",
        "Mindfulness",
        "Science",
        "Fantasy",
        "Productivity"
    ]

    private var searchTask: Task<Void, Never>?

    func submitSearch() {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else {
            state = .idle
            return
        }

        searchTask?.cancel()
        state = .loading
        searchTask = Task { [weak self] in
            await self?.performSearch(for: trimmed)
        }
    }

    func selectTopic(_ topic: String) {
        query = topic
        submitSearch()
    }

    private func performSearch(for text: String) async {
        let encoded = text.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? text
        guard let url = URL(string: "https://openlibrary.org/search.json?q=\(encoded)&limit=20") else {
            state = .error("Invalid search query.")
            return
        }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decoded = try JSONDecoder().decode(SearchResponse.self, from: data)
            if decoded.docs.isEmpty {
                state = .empty
            } else {
                state = .results(decoded.docs)
            }
        } catch {
            if (error as? CancellationError) != nil {
                return
            }
            state = .error("Something went wrong. Please try again.")
        }
    }
}
