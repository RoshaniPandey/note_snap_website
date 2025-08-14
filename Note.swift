import Foundation
import SwiftData

@Model
class Note {
    var title: String
    var content: String
    var category: String
    var date: Date
    var imageData: Data?
    
    init(title: String, content: String, category: String, date: Date = Date(), imageData: Data? = nil) {
        self.title = title
        self.content = content
        self.category = category
        self.date = date
        self.imageData = imageData
    }
}