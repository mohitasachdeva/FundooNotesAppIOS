import Foundation
import SwiftData

@Model
class Note {
    var title: String
    var content: String
    var timestamp: Date
    var colorHex: String // बैकग्राउंड कलर के लिए
    var isPinned: Bool
    var isArchived: Bool
    
    init(title: String, content: String, colorHex: String = "#FFFFFF") {
        self.title = title
        self.content = content
        self.timestamp = Date()
        self.colorHex = colorHex
        self.isPinned = false
        self.isArchived = false
    }
}
