//
//  BookSummary.swift
//  booklist
//
//  Created by たくらてるよし on 2026/05/16.
//

import SwiftData

@Model
final class BookSummary{
    @Attribute(.unique) var id: String
    var title: String
    var thumbnail: String?
    
    init(id: String, title: String, thumbnail: String? = nil) {
        self.id = id
        self.title = title
        self.thumbnail = thumbnail
    }
}
