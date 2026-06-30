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
    var isDeleted: Bool

    var isChecklist: Bool
    var checklistItems: [String]

    var reminderDate: Date?
    var deletedDate: Date?

    init(
        title: String,
        content: String,
        colorHex: String = "#FFFFFF",
        isChecklist: Bool = false,
        reminderDate: Date? = nil,
        checklistItems: [String] = []
    ) {

        self.title = title
        self.content = content
        self.timestamp = Date()

        self.colorHex = colorHex

        self.isPinned = true
        self.isArchived = false
        self.isDeleted = false

        self.isChecklist = isChecklist
        self.checklistItems = checklistItems

        self.reminderDate = reminderDate
        self.deletedDate = nil
    }
}
