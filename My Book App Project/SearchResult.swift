import Foundation

struct SearchResult: Identifiable, Decodable {
    let id: String
    let title: String
    let author: String
    let coverID: Int?
    let firstPublishYear: Int?

    var coverURL: URL? {
        guard let coverID else { return nil }
        return URL(string: "https://covers.openlibrary.org/b/id/\(coverID)-M.jpg")
    }

    private enum CodingKeys: String, CodingKey {
        case key
        case title
        case authorName = "author_name"
        case coverID = "cover_i"
        case firstPublishYear = "first_publish_year"
    }

    init(id: String, title: String, author: String, coverID: Int?, firstPublishYear: Int?) {
        self.id = id
        self.title = title
        self.author = author
        self.coverID = coverID
        self.firstPublishYear = firstPublishYear
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let key = try container.decodeIfPresent(String.self, forKey: .key) ?? UUID().uuidString
        let title = try container.decodeIfPresent(String.self, forKey: .title) ?? "Untitled"
        let authors = try container.decodeIfPresent([String].self, forKey: .authorName) ?? []
        let coverID = try container.decodeIfPresent(Int.self, forKey: .coverID)
        let year = try container.decodeIfPresent(Int.self, forKey: .firstPublishYear)

        self.init(
            id: key,
            title: title,
            author: authors.first ?? "Unknown Author",
            coverID: coverID,
            firstPublishYear: year
        )
    }
}

struct SearchResponse: Decodable {
    let docs: [SearchResult]
}
