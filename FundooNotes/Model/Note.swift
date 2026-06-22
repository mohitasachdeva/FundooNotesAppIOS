import Foundation
import SwiftData

@Model
class Note {
    var title: String
    var content: String
    var timestamp: Date
    
    init(title: String, content: String) {
        self.title = title
        self.content = content
        self.timestamp = Date()
    }
}
