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
    var isChecklist: Bool
    var checklistItems: [String]
    
    // यहाँ डिफ़ॉल्ट वैल्यू के साथ init को अपडेट करें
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
