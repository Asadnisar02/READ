//
//  Book.swift
//  My Book App Project
//
//  Created by Asad Nisar on 12/11/25.
//

import Foundation

// Response from API
struct BookResponse: Codable {
    let works: [Book]
}

// Book model
struct Book: Codable, Identifiable {
    let key: String
    let title: String
    let cover_id: Int?

    var id: String { key }

    var coverURL: String {
        if let cover = cover_id {
            return "https://covers.openlibrary.org/b/id/\(cover)-M.jpg"
        } else {
            return ""
        }
    }
}
