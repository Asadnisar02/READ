import Foundation
import SwiftUI

struct FeaturedBook: Identifiable {
    let id = UUID()
    let title: String
    let author: String
    let coverURL: URL?
    let accentColor: Color

    init(title: String, author: String, coverURLString: String?, accentColor: Color = Color(.systemGray5)) {
        self.title = title
        self.author = author
        if let coverURLString,
           let url = URL(string: coverURLString) {
            self.coverURL = url
        } else {
            self.coverURL = nil
        }
        self.accentColor = accentColor
    }
}

struct HomeSection: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let books: [FeaturedBook]
}

extension HomeSection {
    static let previewData: [HomeSection] = [
        HomeSection(
            title: "Free Books",
            subtitle: "It costs nothing to bag your next great read.",
            books: [
                FeaturedBook(
                    title: "1984",
                    author: "George Orwell",
                    coverURLString: "https://images-na.ssl-images-amazon.com/images/I/71kxa1-0mfL.jpg"
                ),
                FeaturedBook(
                    title: "Capitano: La Guida Alle Emozioni Positive",
                    author: "Raccolta Crescere",
                    coverURLString: nil,
                    accentColor: Color(red: 0.93, green: 0.46, blue: 0.20)
                ),
                FeaturedBook(
                    title: "The Midnight Library",
                    author: "Matt Haig",
                    coverURLString: "https://images-na.ssl-images-amazon.com/images/I/81G%2BxDy7srL.jpg"
                )
            ]
        ),
        HomeSection(
            title: "New Releases",
            subtitle: "Brand-new audiobooks you won’t want to miss.",
            books: [
                FeaturedBook(
                    title: "Inglese: corso completo",
                    author: "Martina Barrio",
                    coverURLString: "https://images-na.ssl-images-amazon.com/images/I/81drfTT9ZfL.jpg"
                ),
                FeaturedBook(
                    title: "Project Hail Mary",
                    author: "Andy Weir",
                    coverURLString: "https://images-na.ssl-images-amazon.com/images/I/81D6OXEsUBL.jpg"
                ),
                FeaturedBook(
                    title: "The Psychology of Money",
                    author: "Morgan Housel",
                    coverURLString: "https://images-na.ssl-images-amazon.com/images/I/81Lb75rUhLL.jpg"
                )
            ]
        )
    ]
}

