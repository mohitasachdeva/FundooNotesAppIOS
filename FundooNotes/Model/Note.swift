import Foundation
import SwiftData

@Model
class Note {
    var title: String
    var content: String
    var timestamp: Date
    var colorHex: String
    var isPinned: Bool
    var isArchived: Bool
    var isChecklist: Bool // यह नई फील्ड है
    var checklistItems: [String] // यह नई फील्ड है
    
    // init को अपडेट किया गया है
    init(title: String, content: String, colorHex: String = "#FFFFFF", isChecklist: Bool = false, checklistItems: [String] = []) {
        self.title = title
        self.content = content
        self.timestamp = Date()
        self.colorHex = colorHex
        self.isPinned = false
        self.isArchived = false
        self.isChecklist = isChecklist
        self.checklistItems = checklistItems
    }
}
